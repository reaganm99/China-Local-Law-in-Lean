import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第二十九条（节选）　物业服务企业退出后，业主大会未选聘新的物业服务企业或者其他管理人，也未实行业主自行管理的，物业所在地的街道办事处或者乡镇人民政府应当指导、组织业主做好住宅区环境卫生、公共照明等工作，相关费用由业主承担。
条件与规范方向核对
-/
def check_2b54dc849111_29 : Rule :=
  ⟨"物业服务企业退出后，业主大会未选聘新的物业服务企业或者其他管理人，也未实行业主自行管理", .condition, "物业所在地的街道办事处或者乡镇人民政府", .duty, "指导、组织业主做好住宅区环境卫生、公共照明等工作，相关费用由业主承担"⟩
theorem rule_2b54dc849111_29 (e : Evidence) :
    (review check_2b54dc849111_29 e = .missing ∨ review check_2b54dc849111_29 e = .prohibited) ↔
    conflict check_2b54dc849111_29 e := conflict_iff check_2b54dc849111_29 e
example : tests check_2b54dc849111_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第四十二条（节选）　本条例施行前竣工的地下管线建设工程档案尚未按照规定移交住房和城乡建设主管部门的，建设单位应当在本条例施行后六个月内移交。
条件与规范方向核对
-/
def check_d8dcdb765c55_42 : Rule :=
  ⟨"本条例施行前竣工的地下管线建设工程档案尚未按照规定移交住房和城乡建设主管部门", .condition, "建设单位", .duty, "在本条例施行后六个月内移交"⟩
theorem rule_d8dcdb765c55_42 (e : Evidence) :
    (review check_d8dcdb765c55_42 e = .missing ∨ review check_d8dcdb765c55_42 e = .prohibited) ↔
    conflict check_d8dcdb765c55_42 e := conflict_iff check_d8dcdb765c55_42 e
example : tests check_d8dcdb765c55_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
