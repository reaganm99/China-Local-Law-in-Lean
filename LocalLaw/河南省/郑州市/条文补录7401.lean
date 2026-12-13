import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第二十七条（节选）　参保人员跨统筹范围流动的，个人账户基金的转移按国家和省有关规定执行。
明列依据与办理记录核对
-/
def check_4f0a86bc985c_27 : Rule :=
  ⟨"参保人员跨统筹范围流动的，个人账户基金的转移", .record, .rule, "按国家和省有关规定", "执行"⟩
theorem rule_4f0a86bc985c_27 (e : Evidence) :
    review check_4f0a86bc985c_27 e = .matched ↔ confirmed check_4f0a86bc985c_27 e :=
  matched_iff check_4f0a86bc985c_27 e
example : tests check_4f0a86bc985c_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第三十一条（节选）　退休、退职人员基本养老金的具体计发办法，按照国家、省、市有关规定执行。
明列依据与办理记录核对
-/
def check_4f0a86bc985c_31 : Rule :=
  ⟨"退休、退职人员基本养老金的具体计发办法，", .record, .rule, "按照国家、省、市有关规定", "执行"⟩
theorem rule_4f0a86bc985c_31 (e : Evidence) :
    review check_4f0a86bc985c_31 e = .matched ↔ confirmed check_4f0a86bc985c_31 e :=
  matched_iff check_4f0a86bc985c_31 e
example : tests check_4f0a86bc985c_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第二条（节选）　市人民政府规章的制定、修改和废止，依照《中华人民共和国立法法》和国务院的有关规定执行。
明列依据与办理记录核对
-/
def check_c00845561029_2 : Rule :=
  ⟨"市人民政府规章的制定、修改和废止，", .record, .rule, "依照《中华人民共和国立法法》和国务院的有关规定", "执行"⟩
theorem rule_c00845561029_2 (e : Evidence) :
    review check_c00845561029_2 e = .matched ↔ confirmed check_c00845561029_2 e :=
  matched_iff check_c00845561029_2 e
example : tests check_c00845561029_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第九条（节选）　规划委员会的组成、议事规则等具体办法按照有关规定执行。
明列依据与办理记录核对
-/
def check_61601bbe5521_9 : Rule :=
  ⟨"规划委员会的组成、议事规则等具体办法", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_61601bbe5521_9 (e : Evidence) :
    review check_61601bbe5521_9 e = .matched ↔ confirmed check_61601bbe5521_9 e :=
  matched_iff check_61601bbe5521_9 e
example : tests check_61601bbe5521_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第三十五条（节选）　对古树名木按照有关规定实行重点保护，
明列依据与办理记录核对
-/
def check_69f5f8104f3f_35 : Rule :=
  ⟨"对古树名木", .record, .rule, "按照有关规定", "实行重点保护"⟩
theorem rule_69f5f8104f3f_35 (e : Evidence) :
    review check_69f5f8104f3f_35 e = .matched ↔ confirmed check_69f5f8104f3f_35 e :=
  matched_iff check_69f5f8104f3f_35 e
example : tests check_69f5f8104f3f_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第二条（节选）　城市房屋租赁，按照《郑州市城市房屋租赁管理条例》及其他有关规定执行。
明列依据与办理记录核对
-/
def check_1f60d6f30c91_2 : Rule :=
  ⟨"城市房屋租赁，", .record, .rule, "按照《郑州市城市房屋租赁管理条例》及其他有关规定", "执行"⟩
theorem rule_1f60d6f30c91_2 (e : Evidence) :
    review check_1f60d6f30c91_2 e = .matched ↔ confirmed check_1f60d6f30c91_2 e :=
  matched_iff check_1f60d6f30c91_2 e
example : tests check_1f60d6f30c91_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第十四条（节选）　单位按住房制度改革的有关规定向职工出售住房，
明列依据与办理记录核对
-/
def check_1f60d6f30c91_14 : Rule :=
  ⟨"单位", .record, .rule, "按住房制度改革的有关规定", "向职工出售住房"⟩
theorem rule_1f60d6f30c91_14 (e : Evidence) :
    review check_1f60d6f30c91_14 e = .matched ↔ confirmed check_1f60d6f30c91_14 e :=
  matched_iff check_1f60d6f30c91_14 e
example : tests check_1f60d6f30c91_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第十一条（节选）　企业、事业单位工会主席、副主席的待遇按照国家和省、市的规定执行。
明列依据与办理记录核对
-/
def check_f4fa7755f77a_11 : Rule :=
  ⟨"企业、事业单位工会主席、副主席的待遇", .record, .rule, "按照国家和省、市的规定", "执行"⟩
theorem rule_f4fa7755f77a_11 (e : Evidence) :
    review check_f4fa7755f77a_11 e = .matched ↔ confirmed check_f4fa7755f77a_11 e :=
  matched_iff check_f4fa7755f77a_11 e
example : tests check_f4fa7755f77a_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第四十二条（节选）　市、县（市）、区总工会及所属事业单位离休、退休人员的工资、补贴等待遇按国家有关规定执行。
明列依据与办理记录核对
-/
def check_f4fa7755f77a_42 : Rule :=
  ⟨"市、县（市）、区总工会及所属事业单位离休、退休人员的工资、补贴等待遇", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_f4fa7755f77a_42 (e : Evidence) :
    review check_f4fa7755f77a_42 e = .matched ↔ confirmed check_f4fa7755f77a_42 e :=
  matched_iff check_f4fa7755f77a_42 e
example : tests check_f4fa7755f77a_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第三十六条（节选）　华侨、港澳台同胞和外国人的殡葬管理，按国家有关规定执行。
明列依据与办理记录核对
-/
def check_4793a41b5594_36 : Rule :=
  ⟨"华侨、港澳台同胞和外国人的殡葬管理，", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_4793a41b5594_36 (e : Evidence) :
    review check_4793a41b5594_36 e = .matched ↔ confirmed check_4793a41b5594_36 e :=
  matched_iff check_4793a41b5594_36 e
example : tests check_4793a41b5594_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第二十四条（节选）　按有关规定对在科技进步中做出突出贡献的单位和个人给予奖励的支出，
明列依据与办理记录核对
-/
def check_f1bcee1d83e9_24 : Rule :=
  ⟨"", .record, .rule, "按有关规定", "对在科技进步中做出突出贡献的单位和个人给予奖励的支出"⟩
theorem rule_f1bcee1d83e9_24 (e : Evidence) :
    review check_f1bcee1d83e9_24 e = .matched ↔ confirmed check_f1bcee1d83e9_24 e :=
  matched_iff check_f1bcee1d83e9_24 e
example : tests check_f1bcee1d83e9_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
