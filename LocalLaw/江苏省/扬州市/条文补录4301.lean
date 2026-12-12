import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第二十四条（节选）　在明清历史城区范围内，禁止下列行为：（一）破坏或者损害扬州古城传统格局和历史风貌；（二）破坏或者损害历史文化街区真实性、完整性及环境风貌；（三）擅自拆除或者损坏文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑和建筑构件；（四）擅自占用或者破坏历代城池遗址；（五）擅自占用或者破坏列入保护名录的古典园林、古井、古桥梁、古牌坊、古碑刻，砍伐、擅自迁移古树名木或者本条例列举的行道树;（六）擅自占用或者破坏工业遗产；（七）在文物、历史建筑上涂污、刻划、乱搭乱建或者擅自移动、拆除其保护标志；（八）擅自挖掘、拓宽、裁弯取直街巷、道路，擅自挖掘地下空间；（九）新建建（构）筑物危及文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑或者其他受保护的建（构）筑物、古遗址的安全和利用；（十）在商业经营活动中使用高音广播喇叭或者采用其他发出高噪声的方法招揽顾客；（十一）其他涉及明清历史城区保护的违法行为。
逐项禁令核对
-/
def check_234192e19514_24 : Rule := ⟨.prohibition, "在明清历史城区范围内，禁止下列行为：", ["破坏或者损害扬州古城传统格局和历史风貌", "破坏或者损害历史文化街区真实性、完整性及环境风貌", "擅自拆除或者损坏文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑和建筑构件", "擅自占用或者破坏历代城池遗址", "擅自占用或者破坏列入保护名录的古典园林、古井、古桥梁、古牌坊、古碑刻，砍伐、擅自迁移古树名木或者本条例列举的行道树", "擅自占用或者破坏工业遗产", "在文物、历史建筑上涂污、刻划、乱搭乱建或者擅自移动、拆除其保护标志", "擅自挖掘、拓宽、裁弯取直街巷、道路，擅自挖掘地下空间", "新建建（构）筑物危及文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑或者其他受保护的建（构）筑物、古遗址的安全和利用", "在商业经营活动中使用高音广播喇叭或者采用其他发出高噪声的方法招揽顾客", "其他涉及明清历史城区保护的违法行为"]⟩
theorem rule_234192e19514_24 (e : Evidence) (k : Nat) (s : String) (h : check_234192e19514_24.items[k]? = some s) :
    (review check_234192e19514_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_234192e19514_24 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_234192e19514_24 e k s h, applicable check_234192e19514_24 e k s h⟩
example : probes check_234192e19514_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第十条（节选）　工程建设单位应当承担扬尘污染防治主体责任，采取下列防治措施：（一）依法进行生态环境影响评价的建设项目，落实生态环境影响报告书、生态环境影响报告表规定的扬尘污染防治措施；（二）建设项目实行招标投标的，在招标文件中要求投标人制定施工现场扬尘污染防治措施，并列入评审内容；（三）按照规定将扬尘污染防治费用列入工程造价，及时足额拨付至施工单位；（四）在施工承包合同中明确施工单位的扬尘污染防治责任，督促施工单位落实扬尘污染防治措施。
逐项履行核对
-/
def check_6a78c034ec17_10 : Rule := ⟨.duty, "工程建设单位应当承担扬尘污染防治主体责任，采取下列防治措施：", ["依法进行生态环境影响评价的建设项目，落实生态环境影响报告书、生态环境影响报告表规定的扬尘污染防治措施", "建设项目实行招标投标的，在招标文件中要求投标人制定施工现场扬尘污染防治措施，并列入评审内容", "按照规定将扬尘污染防治费用列入工程造价，及时足额拨付至施工单位", "在施工承包合同中明确施工单位的扬尘污染防治责任，督促施工单位落实扬尘污染防治措施"]⟩
theorem rule_6a78c034ec17_10 (e : Evidence) (k : Nat) (s : String) (h : check_6a78c034ec17_10.items[k]? = some s) :
    (review check_6a78c034ec17_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6a78c034ec17_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6a78c034ec17_10 e k s h, applicable check_6a78c034ec17_10 e k s h⟩
example : probes check_6a78c034ec17_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第十六条（节选）　公民应当维护公共场所秩序，自觉遵守下列规范：（一）轻声交谈和接打电话，不大声喧哗；（二）不说粗话脏话，不以侮辱性语言、动作挑衅他人；（三）不袒胸赤膊，不着睡衣拖鞋；（四）等候服务依次排队，乘坐电梯先出后进，使用自动扶梯时靠其右侧站立，乘坐公共交通工具有序上车下车；（五）不在禁止吸烟的场所吸烟；（六）不从建（构）筑物内向外抛掷、抛洒物品；（七）不携带导盲犬以外的犬只乘坐公共汽车；（八）除展览、表演等需要外，不携带犬只进入学校、医院、展览馆、影剧院、体育场馆、游乐场以及设有犬只禁入标识的风景名胜区等公共场所；（九）携带犬只出户应当采取牵引带牵引等安全措施；（十）及时清理犬只在公共区域排泄的粪便。
逐项履行核对
-/
def check_8833c3937c2f_16 : Rule := ⟨.duty, "公民应当维护公共场所秩序，自觉遵守下列规范：", ["轻声交谈和接打电话，不大声喧哗", "不说粗话脏话，不以侮辱性语言、动作挑衅他人", "不袒胸赤膊，不着睡衣拖鞋", "等候服务依次排队，乘坐电梯先出后进，使用自动扶梯时靠其右侧站立，乘坐公共交通工具有序上车下车", "不在禁止吸烟的场所吸烟", "不从建（构）筑物内向外抛掷、抛洒物品", "不携带导盲犬以外的犬只乘坐公共汽车", "除展览、表演等需要外，不携带犬只进入学校、医院、展览馆、影剧院、体育场馆、游乐场以及设有犬只禁入标识的风景名胜区等公共场所", "携带犬只出户应当采取牵引带牵引等安全措施", "及时清理犬只在公共区域排泄的粪便"]⟩
theorem rule_8833c3937c2f_16 (e : Evidence) (k : Nat) (s : String) (h : check_8833c3937c2f_16.items[k]? = some s) :
    (review check_8833c3937c2f_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8833c3937c2f_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8833c3937c2f_16 e k s h, applicable check_8833c3937c2f_16 e k s h⟩
example : probes check_8833c3937c2f_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
