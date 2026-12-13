import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第三十八条（节选）　市、县级市、区人民政府及其有关部门实施政务服务好差评制度，
制度运行与推行核对
-/
def check_fdb5285a6d90_38 : Rule :=
  ⟨"市、县级市、区人民政府及其有关部门", .stated, "", .implement, none, "政务服务好差评制度"⟩
theorem rule_fdb5285a6d90_38 (e : Evidence) :
    review check_fdb5285a6d90_38 e = .matched ↔ confirmed check_fdb5285a6d90_38 e :=
  matched_iff check_fdb5285a6d90_38 e
example : tests check_fdb5285a6d90_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第四十一条（节选）　市、县级市、区人民政府建立低空经济专家论证咨询机制，
制度建设动作核对
-/
def check_87fabaf35add_41 : Rule :=
  ⟨"市、县级市、区人民政府", .stated, "", .establish, none, "低空经济专家论证咨询机制"⟩
theorem rule_87fabaf35add_41 (e : Evidence) :
    review check_87fabaf35add_41 e = .matched ↔ confirmed check_87fabaf35add_41 e :=
  matched_iff check_87fabaf35add_41 e
example : tests check_87fabaf35add_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第九条（节选）　本市实行市容环卫责任区制度。
制度运行与推行核对
-/
def check_c19bf90261c5_9 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "市容环卫责任区制度"⟩
theorem rule_c19bf90261c5_9 (e : Evidence) :
    review check_c19bf90261c5_9 e = .matched ↔ confirmed check_c19bf90261c5_9 e :=
  matched_iff check_c19bf90261c5_9 e
example : tests check_c19bf90261c5_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第二十三条（节选）　施工现场实行全员实名制信息化管理制度，
制度运行与推行核对
-/
def check_baea46f1855e_23 : Rule :=
  ⟨"施工现场", .stated, "", .operate, none, "全员实名制信息化管理制度"⟩
theorem rule_baea46f1855e_23 (e : Evidence) :
    review check_baea46f1855e_23 e = .matched ↔ confirmed check_baea46f1855e_23 e :=
  matched_iff check_baea46f1855e_23 e
example : tests check_baea46f1855e_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第二十四条（节选）　招标和政府采购的测绘项目应当实行监理制度。
制度运行与推行核对
-/
def check_e4502911af3b_24 : Rule :=
  ⟨"招标和政府采购的测绘项目", .duty, "", .operate, none, "监理制度"⟩
theorem rule_e4502911af3b_24 (e : Evidence) :
    review check_e4502911af3b_24 e = .matched ↔ confirmed check_e4502911af3b_24 e :=
  matched_iff check_e4502911af3b_24 e
example : tests check_e4502911af3b_24 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第二十九条（节选）　测绘成果依法实行汇交制度。
制度运行与推行核对
-/
def check_e4502911af3b_29 : Rule :=
  ⟨"测绘成果", .stated, "依法", .operate, none, "汇交制度"⟩
theorem rule_e4502911af3b_29 (e : Evidence) :
    review check_e4502911af3b_29 e = .matched ↔ confirmed check_e4502911af3b_29 e :=
  matched_iff check_e4502911af3b_29 e
example : tests check_e4502911af3b_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
