import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第六条（节选）　物业服务企业应当按照要求服从政府统一指挥，
明列依据与办理记录核对
-/
def check_80715d826da0_6 : Rule :=
  ⟨"物业服务企业", .duty, .requirement, "按照要求", "服从政府统一指挥"⟩
theorem rule_80715d826da0_6 (e : Evidence) :
    review check_80715d826da0_6 e = .matched ↔ confirmed check_80715d826da0_6 e :=
  matched_iff check_80715d826da0_6 e
example : tests check_80715d826da0_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第四条（节选）　镇人民政府、街道办事处按照规定做好历史文化名城保护相关工作，
明列依据与办理记录核对
-/
def check_ce53811ab09c_4 : Rule :=
  ⟨"镇人民政府、街道办事处", .record, .rule, "按照规定", "做好历史文化名城保护相关工作"⟩
theorem rule_ce53811ab09c_4 (e : Evidence) :
    review check_ce53811ab09c_4 e = .matched ↔ confirmed check_ce53811ab09c_4 e :=
  matched_iff check_ce53811ab09c_4 e
example : tests check_ce53811ab09c_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第十三条（节选）　居民住宅供水设施按照一户一表、水表出户、集中设置的要求进行设计、建设或者改造。
明列依据与办理记录核对
-/
def check_150bbff7aa16_13 : Rule :=
  ⟨"居民住宅供水设施", .record, .requirement, "按照一户一表、水表出户、集中设置的要求", "进行设计、建设或者改造"⟩
theorem rule_150bbff7aa16_13 (e : Evidence) :
    review check_150bbff7aa16_13 e = .matched ↔ confirmed check_150bbff7aa16_13 e :=
  matched_iff check_150bbff7aa16_13 e
example : tests check_150bbff7aa16_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第二十六条（节选）　市、县（市）、区人民政府及其有关部门对在网格化服务管理工作中作出突出贡献的单位和个人，按照规定给予表扬和奖励。
明列依据与办理记录核对
-/
def check_82a0736ffbda_26 : Rule :=
  ⟨"市、县（市）、区人民政府及其有关部门对在网格化服务管理工作中作出突出贡献的单位和个人，", .record, .rule, "按照规定", "给予表扬和奖励"⟩
theorem rule_82a0736ffbda_26 (e : Evidence) :
    review check_82a0736ffbda_26 e = .matched ↔ confirmed check_82a0736ffbda_26 e :=
  matched_iff check_82a0736ffbda_26 e
example : tests check_82a0736ffbda_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第二十六条（节选）　风景名胜区管理机构依据风景名胜区管理法规和本条例的有关规定，对风景名胜区管理范围内的山林实施保护管理。
明列依据与办理记录核对
-/
def check_3c4888a1fbf9_26 : Rule :=
  ⟨"风景名胜区管理机构", .record, .rule, "依据风景名胜区管理法规和本条例的有关规定", "对风景名胜区管理范围内的山林实施保护管理"⟩
theorem rule_3c4888a1fbf9_26 (e : Evidence) :
    review check_3c4888a1fbf9_26 e = .matched ↔ confirmed check_3c4888a1fbf9_26 e :=
  matched_iff check_3c4888a1fbf9_26 e
example : tests check_3c4888a1fbf9_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第二条（节选）　徐州经济技术开发区管理机构、徐州淮海国际港务区管理机构，根据规定做好农贸市场管理工作。
明列依据与办理记录核对
-/
def check_43566d1db24d_2 : Rule :=
  ⟨"徐州经济技术开发区管理机构、徐州淮海国际港务区管理机构，", .record, .rule, "根据规定", "做好农贸市场管理工作"⟩
theorem rule_43566d1db24d_2 (e : Evidence) :
    review check_43566d1db24d_2 e = .matched ↔ confirmed check_43566d1db24d_2 e :=
  matched_iff check_43566d1db24d_2 e
example : tests check_43566d1db24d_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第四十七条（节选）　旅游主管部门按照国家规定，建立完善旅游不文明行为记录调查报告制度，
明列依据与办理记录核对
-/
def check_fd78f67ece92_47 : Rule :=
  ⟨"旅游主管部门", .record, .rule, "按照国家规定", "建立完善旅游不文明行为记录调查报告制度"⟩
theorem rule_fd78f67ece92_47 (e : Evidence) :
    review check_fd78f67ece92_47 e = .matched ↔ confirmed check_fd78f67ece92_47 e :=
  matched_iff check_fd78f67ece92_47 e
example : tests check_fd78f67ece92_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
