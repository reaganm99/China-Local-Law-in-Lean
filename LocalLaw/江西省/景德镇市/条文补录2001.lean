import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第三十九条（节选）　入廊地下管线权属单位负责所属入廊管线设施的维护和日常管理工作，履行下列义务：（一）按照要求交纳入廊费和日常维护费；（二）按照相关安全技术规程使用和维护管线；（三）建立安全责任制，编制实施所属入廊管线维护和巡查计划，并接受综合管廊运营单位的监督检查；（四）施工时对综合管廊和入廊管线采取有效保护措施；（五）在综合管廊内实施明火作业时，应当取得综合管廊运营单位的同意，施工方案应当符合消防要求；（六）结合综合管廊应急预案制定入廊管线应急预案；（七）保障入廊管线安全运行的其他义务。
清单义务适用
-/
def check_cb9c55c4cc90_39 : Rule := ⟨.duty, "入廊地下管线权属单位负责所属入廊管线设施的维护和日常管理工作，履行下列义务：", ["按照要求交纳入廊费和日常维护费", "按照相关安全技术规程使用和维护管线", "建立安全责任制，编制实施所属入廊管线维护和巡查计划，并接受综合管廊运营单位的监督检查", "施工时对综合管廊和入廊管线采取有效保护措施", "在综合管廊内实施明火作业时，应当取得综合管廊运营单位的同意，施工方案应当符合消防要求", "结合综合管廊应急预案制定入廊管线应急预案", "保障入廊管线安全运行的其他义务"]⟩
theorem rule_cb9c55c4cc90_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_cb9c55c4cc90_39.items[k]? = some s) (a : eligible e s) :
    review check_cb9c55c4cc90_39 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cb9c55c4cc90_39 e k s h a
example : tests check_cb9c55c4cc90_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第三十条（节选）　生活垃圾分类投放应当符合以下规定：（一）可回收物应当投放至可回收物收集容器或者预约再生资源回收经营者回收；（二）有害垃圾应当投放至有害垃圾收集容器，易碎或者含有液体的有害垃圾应当在采取防止破损或者渗漏的措施后投放；（三）厨余垃圾应当投放至厨余垃圾收集容器，不得混入废餐具等不利于后期处理的杂质；（四）其他垃圾应当投放至其他垃圾收集容器。
清单义务适用
-/
def check_b059d200837b_30 : Rule := ⟨.duty, "生活垃圾分类投放应当符合以下规定：", ["可回收物应当投放至可回收物收集容器或者预约再生资源回收经营者回收", "有害垃圾应当投放至有害垃圾收集容器，易碎或者含有液体的有害垃圾应当在采取防止破损或者渗漏的措施后投放", "厨余垃圾应当投放至厨余垃圾收集容器，不得混入废餐具等不利于后期处理的杂质", "其他垃圾应当投放至其他垃圾收集容器"]⟩
theorem rule_b059d200837b_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_b059d200837b_30.items[k]? = some s) (a : eligible e s) :
    review check_b059d200837b_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b059d200837b_30 e k s h a
example : tests check_b059d200837b_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第二十一条（节选）　实行区域性整体保护的特定区域，应当具备下列特征：（一）陶瓷文化资源丰富、存续状态良好；（二）陶瓷传统制造技艺集中，且具有较高的历史、文化价值和鲜明的区域特色；（三）陶瓷文化资源所依存的自然环境和人文环境良好；（四）社会公众的文化认同感和参与保护的自觉性较高。
清单义务适用
-/
def check_1b8a3df69929_21 : Rule := ⟨.duty, "实行区域性整体保护的特定区域，应当具备下列特征：", ["陶瓷文化资源丰富、存续状态良好", "陶瓷传统制造技艺集中，且具有较高的历史、文化价值和鲜明的区域特色", "陶瓷文化资源所依存的自然环境和人文环境良好", "社会公众的文化认同感和参与保护的自觉性较高"]⟩
theorem rule_1b8a3df69929_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_1b8a3df69929_21.items[k]? = some s) (a : eligible e s) :
    review check_1b8a3df69929_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1b8a3df69929_21 e k s h a
example : tests check_1b8a3df69929_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
