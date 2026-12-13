import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第十一条（节选）　省航道规划由省人民政府交通运输主管部门会同同级发展改革、水行政等部门编制，
会同机构与办理环节
-/
def check_35f68b6191dd_11 : Rule :=
  ⟨"省航道规划由省人民政府交通运输主管部门", "同级发展改革、水行政等部门", "编制", false⟩
theorem rule_35f68b6191dd_11 (e : Evidence) :
    review check_35f68b6191dd_11 e = .matched ↔ confirmed check_35f68b6191dd_11 e :=
  matched_iff check_35f68b6191dd_11 e
example : tests check_35f68b6191dd_11 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第十条（节选）　县道规划由县级交通运输主管部门会同同级有关部门编制，
会同机构与办理环节
-/
def check_9104310cc12f_10 : Rule :=
  ⟨"县道规划由县级交通运输主管部门", "同级有关部门", "编制", false⟩
theorem rule_9104310cc12f_10 (e : Evidence) :
    review check_9104310cc12f_10 e = .matched ↔ confirmed check_9104310cc12f_10 e :=
  matched_iff check_9104310cc12f_10 e
example : tests check_9104310cc12f_10 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第七条（节选）　全省开发利用水资源和防治水害区域综合规划，由省水行政主管部门会同有关部门编制，
会同机构与办理环节
-/
def check_3241d34b8d9a_7 : Rule :=
  ⟨"全省开发利用水资源和防治水害区域综合规划，由省水行政主管部门", "有关部门", "编制", false⟩
theorem rule_3241d34b8d9a_7 (e : Evidence) :
    review check_3241d34b8d9a_7 e = .matched ↔ confirmed check_3241d34b8d9a_7 e :=
  matched_iff check_3241d34b8d9a_7 e
example : tests check_3241d34b8d9a_7 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第十六条（节选）　县级以上机关事务管理部门会同有关部门负责机关办公场所保障工作，
会同机构与办理环节
-/
def check_adac27b83a11_16 : Rule :=
  ⟨"县级以上机关事务管理部门", "有关部门", "负责机关办公场所保障工作", false⟩
theorem rule_adac27b83a11_16 (e : Evidence) :
    review check_adac27b83a11_16 e = .matched ↔ confirmed check_adac27b83a11_16 e :=
  matched_iff check_adac27b83a11_16 e
example : tests check_adac27b83a11_16 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第八条（节选）　省烟草专卖行政主管部门会同省人民政府有关部门加强对烟叶种植的规划管理，
会同机构与办理环节
-/
def check_c80d7d012819_8 : Rule :=
  ⟨"省烟草专卖行政主管部门", "省人民政府有关部门", "加强对烟叶种植的规划管理", false⟩
theorem rule_c80d7d012819_8 (e : Evidence) :
    review check_c80d7d012819_8 e = .matched ↔ confirmed check_c80d7d012819_8 e :=
  matched_iff check_c80d7d012819_8 e
example : tests check_c80d7d012819_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
