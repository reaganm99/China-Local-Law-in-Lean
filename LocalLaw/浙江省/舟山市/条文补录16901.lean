import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第四十二条（节选）　本条例所称城市绿地包括：（一）公园绿地：指向公众开放，以游憩为主要功能，兼具生态、美化、防灾等作用的绿地（含其范围内的水域）。（二）生产绿地：指为城市绿化提供苗木、花草、种子的苗圃、草圃、花圃等圃地。
按共同前提逐项核对前两项归属
-/
def check_c4dc3e24eb88_42 : Rule :=
  ⟨"本条例所称城市绿地包括", .member, "公园绿地：指向公众开放，以游憩为主要功能，兼具生态、美化、防灾等作用的绿地（含其范围内的水域）", "生产绿地：指为城市绿化提供苗木、花草、种子的苗圃、草圃、花圃等圃地"⟩
theorem rule_c4dc3e24eb88_42 (e : Evidence) (i : Position) :
    review check_c4dc3e24eb88_42 e i = .listed ↔
    e.applies check_c4dc3e24eb88_42 i (words check_c4dc3e24eb88_42 i) = .yes ∧
    e.fact check_c4dc3e24eb88_42 i (words check_c4dc3e24eb88_42 i) = .yes :=
  positive_iff check_c4dc3e24eb88_42 e i
example : tests check_c4dc3e24eb88_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第十九条（节选）　乘客有以下行为的，出租汽车驾驶员有权拒绝提供服务：（一）携带易燃、易爆、有毒等危害公共安全的物品乘车；（二）携带行李超过行李厢容积；
按共同前提逐项核对前两项归属
-/
def check_f6201bbfb285_19 : Rule :=
  ⟨"乘客有以下行为的，出租汽车驾驶员有权拒绝提供服务", .member, "携带易燃、易爆、有毒等危害公共安全的物品乘车", "携带行李超过行李厢容积"⟩
theorem rule_f6201bbfb285_19 (e : Evidence) (i : Position) :
    review check_f6201bbfb285_19 e i = .listed ↔
    e.applies check_f6201bbfb285_19 i (words check_f6201bbfb285_19 i) = .yes ∧
    e.fact check_f6201bbfb285_19 i (words check_f6201bbfb285_19 i) = .yes :=
  positive_iff check_f6201bbfb285_19 e i
example : tests check_f6201bbfb285_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第十七条（节选）　下列人文资源和自然资源的真实性、完整性应当依法严格保护:(一)人文资源:以普济寺、法雨寺、多宝塔等为代表的寺庙古建筑和以杨枝观音碑、潮音洞摩崖石刻等为代表的碑刻石刻等不可移动文物;以梵文贝叶经、山海宫阙图、三清图等为代表的可移动文物;以双泉禅院、洛迦山妙湛塔等为代表的历史建筑;以海天佛国石、磐陀石、二龟听法石、短姑圣迹、梅岑古道、香云古道、妙庄严古道等为代表的名胜古迹;以观音传说、观音香会、普陀山佛茶茶道为代表的非物质文化遗产等;(二)自然资源:以梵音洞、潮音洞、灵鹫峰、千丈岩、乌石塘等为代表的地质地貌遗迹;以古洞潮声、华顶云涛、磐陀夕照等为代表的自然景观;以千步沙、百步沙、东沙、南沙等为代表的沙滩资源;以中华穿山甲、黄嘴白鹭、獐、寒竹(观音竹)、普陀樟、舟山新木姜子等为代表的珍稀、特色野生动植物;以普陀鹅耳枥、罗汉松、台湾蚊母树和千年古樟为代表的古树名木等。
按共同前提逐项核对前两项归属
-/
def check_c9b5e131215f_17 : Rule :=
  ⟨"下列人文资源和自然资源的真实性、完整性应当依法严格保护", .member, "人文资源:以普济寺、法雨寺、多宝塔等为代表的寺庙古建筑和以杨枝观音碑、潮音洞摩崖石刻等为代表的碑刻石刻等不可移动文物;以梵文贝叶经、山海宫阙图、三清图等为代表的可移动文物;以双泉禅院、洛迦山妙湛塔等为代表的历史建筑;以海天佛国石、磐陀石、二龟听法石、短姑圣迹、梅岑古道、香云古道、妙庄严古道等为代表的名胜古迹;以观音传说、观音香会、普陀山佛茶茶道为代表的非物质文化遗产等", "自然资源:以梵音洞、潮音洞、灵鹫峰、千丈岩、乌石塘等为代表的地质地貌遗迹;以古洞潮声、华顶云涛、磐陀夕照等为代表的自然景观;以千步沙、百步沙、东沙、南沙等为代表的沙滩资源;以中华穿山甲、黄嘴白鹭、獐、寒竹(观音竹)、普陀樟、舟山新木姜子等为代表的珍稀、特色野生动植物;以普陀鹅耳枥、罗汉松、台湾蚊母树和千年古樟为代表的古树名木等"⟩
theorem rule_c9b5e131215f_17 (e : Evidence) (i : Position) :
    review check_c9b5e131215f_17 e i = .listed ↔
    e.applies check_c9b5e131215f_17 i (words check_c9b5e131215f_17 i) = .yes ∧
    e.fact check_c9b5e131215f_17 i (words check_c9b5e131215f_17 i) = .yes :=
  positive_iff check_c9b5e131215f_17 e i
example : tests check_c9b5e131215f_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
