import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第三十六条（节选）　供热温度测量的具体操作规范，由市供热行政主管部门会同市质量监督行政主管部门规定。
会同机构与办理环节
-/
def check_0d7fe684ef23_36 : Rule :=
  ⟨"供热温度测量的具体操作规范，由市供热行政主管部门", "市质量监督行政主管部门", "规定", false⟩
theorem rule_0d7fe684ef23_36 (e : Evidence) :
    review check_0d7fe684ef23_36 e = .matched ↔ confirmed check_0d7fe684ef23_36 e :=
  matched_iff check_0d7fe684ef23_36 e
example : tests check_0d7fe684ef23_36 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第三十七条（节选）　市容环境卫生管理机构可以会同有关部门通过报刊、广播、电视、互联网等媒体，
可选会同办理环节
-/
def check_785c70d9d9af_37 : Rule :=
  ⟨"市容环境卫生管理机构可以", "有关部门", "通过报刊、广播、电视、互联网等媒体", true⟩
theorem rule_785c70d9d9af_37 (e : Evidence) :
    review check_785c70d9d9af_37 e = .matched ↔ confirmed check_785c70d9d9af_37 e :=
  matched_iff check_785c70d9d9af_37 e
example : tests check_785c70d9d9af_37 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .unused, .pending] := by rfl

end LocalLaw.Supplement
