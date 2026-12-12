import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第三十六条（节选）　乡、镇人民代表大会代表应当按照规定出席乡、镇人民代表大会会议，
明示办理依据核对
-/
def check_5b8472ceeae1_36 : Rule :=
  ⟨"乡、镇人民代表大会代表应当", false, "按照规定", "出席乡、镇人民代表大会会议", .rules, false⟩
theorem rule_5b8472ceeae1_36 (e : Evidence) :
    review check_5b8472ceeae1_36 e = .met ↔ observed check_5b8472ceeae1_36 e :=
  met_iff check_5b8472ceeae1_36 e
example : tests check_5b8472ceeae1_36 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第三十五条（节选）　会议期间有关机关或者组织对代表建议、批评和意见的书面答复，应当按照规定格式和份数，
明示办理依据核对
-/
def check_d7a4c312e6e7_35 : Rule :=
  ⟨"会议期间有关机关或者组织对代表建议、批评和意见的书面答复，应当", false, "按照规定", "格式和份数", .rules, false⟩
theorem rule_d7a4c312e6e7_35 (e : Evidence) :
    review check_d7a4c312e6e7_35 e = .met ↔ observed check_d7a4c312e6e7_35 e :=
  met_iff check_d7a4c312e6e7_35 e
example : tests check_d7a4c312e6e7_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第四十六条（节选）　热源单位、供热单位应当按照规定对其维护管理的重要供热设施，
明示办理依据核对
-/
def check_972a537b5bc5_46 : Rule :=
  ⟨"热源单位、供热单位应当", false, "按照规定", "对其维护管理的重要供热设施", .rules, false⟩
theorem rule_972a537b5bc5_46 (e : Evidence) :
    review check_972a537b5bc5_46 e = .met ↔ observed check_972a537b5bc5_46 e :=
  met_iff check_972a537b5bc5_46 e
example : tests check_972a537b5bc5_46 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第十九条（节选）　散装水泥和预拌混凝土生产、经营、运输、使用的单位和个人，应当依照有关规定于每月五日前向统计行政主管部门、散装水泥和预拌混凝土管理机构报送有关统计报表。
明示办理依据核对
-/
def check_7eb7bb3d4109_19 : Rule :=
  ⟨"散装水泥和预拌混凝土生产、经营、运输、使用的单位和个人，应当", false, "依照有关规定", "于每月五日前向统计行政主管部门、散装水泥和预拌混凝土管理机构报送有关统计报表", .rules, false⟩
theorem rule_7eb7bb3d4109_19 (e : Evidence) :
    review check_7eb7bb3d4109_19 e = .met ↔ observed check_7eb7bb3d4109_19 e :=
  met_iff check_7eb7bb3d4109_19 e
example : tests check_7eb7bb3d4109_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文节选
第十九条（节选）　直接或者间接向水体排放污染物的单位，应当按照规定，向所在地生态环境主管部门申报登记拥有的水污染物排放设施、处理设施和在正常作业条件下排放水污染物的种类、数量和浓度，
明示办理依据核对
-/
def check_c27d2bfe9133_19 : Rule :=
  ⟨"直接或者间接向水体排放污染物的单位，应当", false, "按照规定", "向所在地生态环境主管部门申报登记拥有的水污染物排放设施、处理设施和在正常作业条件下排放水污染物的种类、数量和浓度", .rules, false⟩
theorem rule_c27d2bfe9133_19 (e : Evidence) :
    review check_c27d2bfe9133_19 e = .met ↔ observed check_c27d2bfe9133_19 e :=
  met_iff check_c27d2bfe9133_19 e
example : tests check_c27d2bfe9133_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
