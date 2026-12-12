import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第十七条（节选）　经人民政府设置临时经营场所的区域，经营者应当遵循以下规定：（一）按照规定的地点、范围、时间经营；（二）按照规定配备经营设施和卫生设施，保持整洁完好、摆放有序；（三）按照规定处理废弃物和污水，保持地面清洁；（四）其他有关市容和环境卫生管理的规定。
清单义务适用
-/
def check_4d364b380e72_17 : Rule := ⟨.duty, "经人民政府设置临时经营场所的区域，经营者应当遵循以下规定：", ["按照规定的地点、范围、时间经营", "按照规定配备经营设施和卫生设施，保持整洁完好、摆放有序", "按照规定处理废弃物和污水，保持地面清洁", "其他有关市容和环境卫生管理的规定"]⟩
theorem rule_4d364b380e72_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_4d364b380e72_17.items[k]? = some s) (a : eligible e s) :
    review check_4d364b380e72_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4d364b380e72_17 e k s h a
example : tests check_4d364b380e72_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《永州市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c
原文节选
第五条（节选）　互联网租赁电动自行车企业以及使用电动自行车从事快递、外卖等经营活动的企业，应当履行下列电动自行车消防安全管理责任：（一）制定电动自行车消防安全管理规章制度，明确消防安全责任人；（二）规范电动自行车停放、充电场所设置和管理，配备专门管理人员；（三）落实电动自行车维修、保养、停放、充电等消防安全管理要求，组织开展消防安全宣传教育；（四）其他依法应当履行的消防安全责任。
清单义务适用
-/
def check_eac6d953b157_5 : Rule := ⟨.duty, "互联网租赁电动自行车企业以及使用电动自行车从事快递、外卖等经营活动的企业，应当履行下列电动自行车消防安全管理责任：", ["制定电动自行车消防安全管理规章制度，明确消防安全责任人", "规范电动自行车停放、充电场所设置和管理，配备专门管理人员", "落实电动自行车维修、保养、停放、充电等消防安全管理要求，组织开展消防安全宣传教育", "其他依法应当履行的消防安全责任"]⟩
theorem rule_eac6d953b157_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_eac6d953b157_5.items[k]? = some s) (a : eligible e s) :
    review check_eac6d953b157_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_eac6d953b157_5 e k s h a
example : tests check_eac6d953b157_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
