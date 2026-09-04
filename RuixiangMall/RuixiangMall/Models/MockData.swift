import Foundation
import SwiftUI

enum MockData {
    static let posts: [Post] = [
        Post(
            author: User(name: "向日葵", avatarSymbol: "sun.max.fill", avatarColor: .orange, level: 3),
            title: "踏遍红土山丘，伴亲友与萌犬",
            content: "寻一处郊外红土山坡散心，脚下是细腻赤红的泥土，远处层叠青山铺展在晴空下，满眼鲜活绿意，隔绝了城市里所有喧嚣。同行的家人带着两只小狗，平淡的瞬间，藏着最治愈的烟火温柔。",
            imageURL: "https://picsum.photos/seed/redhill/800/500",
            timeAgo: "12小时前",
            topic: "夏穿百丽 看我百变！",
            viewCount: 2,
            commentCount: 0,
            likeCount: 0,
            product: Product(
                name: "西屋WestingHouse 空气循环扇",
                recommendation: "好有亲情推荐",
                imageURL: "https://picsum.photos/seed/fan/200/200",
                price: 299
            )
        ),
        Post(
            author: User(name: "前路漫漫是星途", avatarSymbol: "sparkles", avatarColor: .purple, level: 3),
            title: "瑞享生活众筹限定｜奇瑞x百丽联名德训鞋，车主专属仪式感好物",
            content: "第一次参与众筹就被这双鞋惊艳到了，复古德训鞋型搭配奇瑞元素刺绣，低调又有辨识度。鞋底软弹，上脚舒服，通勤和周末出游都合适，车主群里已经好几个朋友问链接了。",
            imageURL: "https://picsum.photos/seed/sneaker/800/500",
            timeAgo: "1天前",
            topic: "车主好物分享",
            viewCount: 128,
            commentCount: 6,
            likeCount: 23,
            product: Product(
                name: "奇瑞x百丽联名德训鞋",
                recommendation: "车主专属限定款",
                imageURL: "https://picsum.photos/seed/shoe/200/200",
                price: 499
            )
        ),
        Post(
            author: User(name: "山野小厨", avatarSymbol: "leaf.fill", avatarColor: .green, level: 5),
            title: "露营三天两夜，一口锅搞定所有早餐",
            content: "带着这只轻量铸铁锅去了湖边露营，煎蛋、烤吐司、煮咖啡全靠它。导热快又均匀，收纳起来也不占地方。清晨湖面起雾，锅里滋滋作响，是这次旅行最难忘的画面。",
            imageURL: "https://picsum.photos/seed/camping/800/500",
            timeAgo: "2天前",
            topic: "周末去哪儿",
            viewCount: 356,
            commentCount: 18,
            likeCount: 67,
            product: Product(
                name: "轻量铸铁露营煎锅 20cm",
                recommendation: "露营党必备",
                imageURL: "https://picsum.photos/seed/pan/200/200",
                price: 168
            )
        ),
        Post(
            author: User(name: "咖啡不加糖", avatarSymbol: "cup.and.saucer.fill", avatarColor: .brown, level: 2),
            title: "在家复刻咖啡馆的手冲体验",
            content: "入手这套手冲壶+滤杯组合已经一个月，每天早上花十分钟给自己冲一杯，慢慢注水看咖啡粉膨胀的过程特别解压。壶嘴控流很稳，新手也能冲出层次感。",
            imageURL: "https://picsum.photos/seed/coffee/800/500",
            timeAgo: "3天前",
            topic: "生活仪式感",
            viewCount: 512,
            commentCount: 24,
            likeCount: 98,
            product: Product(
                name: "手冲咖啡壶滤杯套装",
                recommendation: "新手友好推荐",
                imageURL: "https://picsum.photos/seed/kettle/200/200",
                price: 239
            )
        ),
        Post(
            author: User(name: "追光少年", avatarSymbol: "camera.fill", avatarColor: .blue, level: 4),
            title: "海边日落延时摄影，三脚架真的很重要",
            content: "这次去海边拍日落，用了新买的碳纤维三脚架，风大也很稳，延时视频一点没抖。折叠后只有一瓶水的长度，塞进背包侧袋刚刚好，出门拍照再也不用纠结带不带了。",
            imageURL: "https://picsum.photos/seed/sunset/800/500",
            timeAgo: "5天前",
            topic: "随手拍",
            viewCount: 1024,
            commentCount: 42,
            likeCount: 215,
            product: Product(
                name: "碳纤维便携三脚架",
                recommendation: "摄影爱好者推荐",
                imageURL: "https://picsum.photos/seed/tripod/200/200",
                price: 359
            )
        )
    ]
}
