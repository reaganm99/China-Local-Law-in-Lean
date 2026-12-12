import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第三十条（节选）　城市工程施工现场应当符合以下规定：（一）在批准的占地范围内封闭作业；（二）渣土及时清运，保持整洁；（三）驶离工地的车辆保持清洁；（四）施工用水按照规定排放；（五）泥浆不得外泄污染路面；（六）临街工地周围设置安全护栏和围蔽设施；（七）停工场地及时整理并作必要的覆盖；（八）工程竣工后，及时清理和平整场地；（九）工地的厨房、厕所符合卫生要求。
清单义务适用
-/
def check_9747cfaed074_30 : Rule := ⟨.duty, "城市工程施工现场应当符合以下规定：", ["在批准的占地范围内封闭作业", "渣土及时清运，保持整洁", "驶离工地的车辆保持清洁", "施工用水按照规定排放", "泥浆不得外泄污染路面", "临街工地周围设置安全护栏和围蔽设施", "停工场地及时整理并作必要的覆盖", "工程竣工后，及时清理和平整场地", "工地的厨房、厕所符合卫生要求"]⟩
theorem rule_9747cfaed074_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_9747cfaed074_30.items[k]? = some s) (a : eligible e s) :
    review check_9747cfaed074_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9747cfaed074_30 e k s h a
example : tests check_9747cfaed074_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第十四条（节选）　建设工程配套生活垃圾分类设施，应当符合以下要求：（一）新建、改建、扩建建设项目配套建设的垃圾投放点，应当按照要求设置，具备生活垃圾收集容器集中放置场所的功能；（二）已有的垃圾转运站、垃圾容器间应当逐步改造为符合生活垃圾分类要求的生活垃圾转运场所、生活垃圾收集容器集中放置场所。
清单义务适用
-/
def check_3e9bab3be2d2_14 : Rule := ⟨.duty, "建设工程配套生活垃圾分类设施，应当符合以下要求：", ["新建、改建、扩建建设项目配套建设的垃圾投放点，应当按照要求设置，具备生活垃圾收集容器集中放置场所的功能", "已有的垃圾转运站、垃圾容器间应当逐步改造为符合生活垃圾分类要求的生活垃圾转运场所、生活垃圾收集容器集中放置场所"]⟩
theorem rule_3e9bab3be2d2_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_3e9bab3be2d2_14.items[k]? = some s) (a : eligible e s) :
    review check_3e9bab3be2d2_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3e9bab3be2d2_14 e k s h a
example : tests check_3e9bab3be2d2_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
