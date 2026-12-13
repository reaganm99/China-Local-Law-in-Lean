import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第二十七条（节选）　因公共服务设施、市政基础设施建设确需临时占用公园用地的，按照临时占用城镇绿地的法定程序报批后方可实施。
明列依据与办理记录核对
-/
def check_91a3e2e534f7_27 : Rule :=
  ⟨"因公共服务设施、市政基础设施建设确需临时占用公园用地的，", .record, .process, "按照临时占用城镇绿地的法定程序", "报批后方可实施"⟩
theorem rule_91a3e2e534f7_27 (e : Evidence) :
    review check_91a3e2e534f7_27 e = .matched ↔ confirmed check_91a3e2e534f7_27 e :=
  matched_iff check_91a3e2e534f7_27 e
example : tests check_91a3e2e534f7_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第五十二条（节选）　地方性法规解释草案的表决和公布，依照地方性法规草案的表决和公布的有关规定办理。
明列依据与办理记录核对
-/
def check_8857ef91bd5b_52 : Rule :=
  ⟨"地方性法规解释草案的表决和公布，", .record, .rule, "依照地方性法规草案的表决和公布的有关规定", "办理"⟩
theorem rule_8857ef91bd5b_52 (e : Evidence) :
    review check_8857ef91bd5b_52 e = .matched ↔ confirmed check_8857ef91bd5b_52 e :=
  matched_iff check_8857ef91bd5b_52 e
example : tests check_8857ef91bd5b_52 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第三十条（节选）　经营者应当按照国家有关规定加强对运营车辆的管理，
明列依据与办理记录核对
-/
def check_11d0d8697cc2_30 : Rule :=
  ⟨"经营者", .duty, .rule, "按照国家有关规定", "加强对运营车辆的管理"⟩
theorem rule_11d0d8697cc2_30 (e : Evidence) :
    review check_11d0d8697cc2_30 e = .matched ↔ confirmed check_11d0d8697cc2_30 e :=
  matched_iff check_11d0d8697cc2_30 e
example : tests check_11d0d8697cc2_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第十七条（节选）　立体绿化和绿荫停车场的面积可折算建设项目的绿地面积，具体折算办法按照省人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_3b0caa63b752_17 : Rule :=
  ⟨"立体绿化和绿荫停车场的面积可折算建设项目的绿地面积，具体折算办法", .record, .rule, "按照省人民政府有关规定", "执行"⟩
theorem rule_3b0caa63b752_17 (e : Evidence) :
    review check_3b0caa63b752_17 e = .matched ↔ confirmed check_3b0caa63b752_17 e :=
  matched_iff check_3b0caa63b752_17 e
example : tests check_3b0caa63b752_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第二十二条（节选）　在志愿服务组织中，根据中国共产党章程的规定，设立中国共产党组织，
明列依据与办理记录核对
-/
def check_fd2b0c6a2d57_22 : Rule :=
  ⟨"在志愿服务组织中，", .record, .rule, "根据中国共产党章程的规定", "设立中国共产党组织"⟩
theorem rule_fd2b0c6a2d57_22 (e : Evidence) :
    review check_fd2b0c6a2d57_22 e = .matched ↔ confirmed check_fd2b0c6a2d57_22 e :=
  matched_iff check_fd2b0c6a2d57_22 e
example : tests check_fd2b0c6a2d57_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第二条（节选）　保障性住房租赁按照国家、本省、本市的有关规定执行。
明列依据与办理记录核对
-/
def check_817aa7a2d896_2 : Rule :=
  ⟨"保障性住房租赁", .record, .rule, "按照国家、本省、本市的有关规定", "执行"⟩
theorem rule_817aa7a2d896_2 (e : Evidence) :
    review check_817aa7a2d896_2 e = .matched ↔ confirmed check_817aa7a2d896_2 e :=
  matched_iff check_817aa7a2d896_2 e
example : tests check_817aa7a2d896_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第二十一条（节选）　民办学校的受教育者学籍、学历的管理，按照国家、省、市教育行政部门的有关规定执行。
明列依据与办理记录核对
-/
def check_039f9bb9df6c_21 : Rule :=
  ⟨"民办学校的受教育者学籍、学历的管理，", .record, .rule, "按照国家、省、市教育行政部门的有关规定", "执行"⟩
theorem rule_039f9bb9df6c_21 (e : Evidence) :
    review check_039f9bb9df6c_21 e = .matched ↔ confirmed check_039f9bb9df6c_21 e :=
  matched_iff check_039f9bb9df6c_21 e
example : tests check_039f9bb9df6c_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文节选
第十八条（节选）　经业主大会决定或者按照管理规约的规定，物业服务企业利用电梯投放商业广告的收入，
明列依据与办理记录核对
-/
def check_fd313632330b_18 : Rule :=
  ⟨"经业主大会决定或者", .record, .rule, "按照管理规约的规定", "物业服务企业利用电梯投放商业广告的收入"⟩
theorem rule_fd313632330b_18 (e : Evidence) :
    review check_fd313632330b_18 e = .matched ↔ confirmed check_fd313632330b_18 e :=
  matched_iff check_fd313632330b_18 e
example : tests check_fd313632330b_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
