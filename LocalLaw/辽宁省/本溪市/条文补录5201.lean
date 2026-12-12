import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第二条（节选）　供水、电力、邮政、电信、广播电视、消防等城市公共基础设施的管理，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_e302e78354fc_2 : Rule :=
  ⟨"供水、电力、邮政、电信、广播电视、消防等城市公共基础设施的管理，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_e302e78354fc_2 (e : Evidence) :
    review check_e302e78354fc_2 e = .conforms ↔ aligned check_e302e78354fc_2 e :=
  aligned_iff check_e302e78354fc_2 e
example : tests check_e302e78354fc_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第十三条（节选）　市政设施建设工程实行保修制度，保修期限按照国家有关规定执行。
单类引用要求核对
-/
def check_e302e78354fc_13 : Rule :=
  ⟨"市政设施建设工程实行保修制度，保修期限", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_e302e78354fc_13 (e : Evidence) :
    review check_e302e78354fc_13 e = .conforms ↔ aligned check_e302e78354fc_13 e :=
  aligned_iff check_e302e78354fc_13 e
example : tests check_e302e78354fc_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第十二条（节选）　国有森林资源流转依照国家和省有关规定进行。
两类引用要求核对
-/
def check_f68e13a011d1_12 : Rule :=
  ⟨"国有森林资源流转", "依照国家和省有关规定", .national, (some .provincial), "进行"⟩
theorem rule_f68e13a011d1_12 (e : Evidence) :
    review check_f68e13a011d1_12 e = .conforms ↔ aligned check_f68e13a011d1_12 e :=
  aligned_iff check_f68e13a011d1_12 e
example : tests check_f68e13a011d1_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第十一条（节选）　公墓必须由从事殡葬服务的事业单位依照国家、省有关规定建设和经营管理。
两类引用要求核对
-/
def check_8e4aec44149c_11 : Rule :=
  ⟨"公墓必须由从事殡葬服务的事业单位", "依照国家、省有关规定", .national, (some .provincial), "建设和经营管理"⟩
theorem rule_8e4aec44149c_11 (e : Evidence) :
    review check_8e4aec44149c_11 e = .conforms ↔ aligned check_8e4aec44149c_11 e :=
  aligned_iff check_8e4aec44149c_11 e
example : tests check_8e4aec44149c_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第十三条（节选）　依据国家有关规定，统筹开展农村建设用地、历史遗留工矿废弃地和自然灾害毁损土地的整治，提高建设用地利用效率和效益。
单类引用要求核对
-/
def check_bc8565d3c73d_13 : Rule :=
  ⟨"", "依据国家有关规定", .national, none, "统筹开展农村建设用地、历史遗留工矿废弃地和自然灾害毁损土地的整治，提高建设用地利用效率和效益"⟩
theorem rule_bc8565d3c73d_13 (e : Evidence) :
    review check_bc8565d3c73d_13 e = .conforms ↔ aligned check_bc8565d3c73d_13 e :=
  aligned_iff check_bc8565d3c73d_13 e
example : tests check_bc8565d3c73d_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第三十九条（节选）　国家机关和使用财政资金的其他组织应当按照国家有关规定优先采购和使用节能环保产品，节约用能、用水和办公用品使用。
单类引用要求核对
-/
def check_bc8565d3c73d_39 : Rule :=
  ⟨"国家机关和使用财政资金的其他组织应当", "按照国家有关规定", .national, none, "优先采购和使用节能环保产品，节约用能、用水和办公用品使用"⟩
theorem rule_bc8565d3c73d_39 (e : Evidence) :
    review check_bc8565d3c73d_39 e = .conforms ↔ aligned check_bc8565d3c73d_39 e :=
  aligned_iff check_bc8565d3c73d_39 e
example : tests check_bc8565d3c73d_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第十六条（节选）　从事生活垃圾经营性收集、运输及处置的单位，应当按照国家有关规定取得收集、运输及处置许可，签订经营协议。
单类引用要求核对
-/
def check_b347e2929cd9_16 : Rule :=
  ⟨"从事生活垃圾经营性收集、运输及处置的单位，应当", "按照国家有关规定", .national, none, "取得收集、运输及处置许可，签订经营协议"⟩
theorem rule_b347e2929cd9_16 (e : Evidence) :
    review check_b347e2929cd9_16 e = .conforms ↔ aligned check_b347e2929cd9_16 e :=
  aligned_iff check_b347e2929cd9_16 e
example : tests check_b347e2929cd9_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第十七条（节选）　环城森林公园内的森林、林木按照有关法律法规的规定确定权属。
两类引用要求核对
-/
def check_98ce71ba8d75_17 : Rule :=
  ⟨"环城森林公园内的森林、林木", "按照有关法律法规的规定", .laws, (some .regulations), "确定权属"⟩
theorem rule_98ce71ba8d75_17 (e : Evidence) :
    review check_98ce71ba8d75_17 e = .conforms ↔ aligned check_98ce71ba8d75_17 e :=
  aligned_iff check_98ce71ba8d75_17 e
example : tests check_98ce71ba8d75_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第二十五条（节选）　环城森林公园内的河流、湖泊和瀑布等水体资源，按照有关法律、法规规定进行保护和利用。
两类引用要求核对
-/
def check_98ce71ba8d75_25 : Rule :=
  ⟨"环城森林公园内的河流、湖泊和瀑布等水体资源，", "按照有关法律、法规规定", .laws, (some .regulations), "进行保护和利用"⟩
theorem rule_98ce71ba8d75_25 (e : Evidence) :
    review check_98ce71ba8d75_25 e = .conforms ↔ aligned check_98ce71ba8d75_25 e :=
  aligned_iff check_98ce71ba8d75_25 e
example : tests check_98ce71ba8d75_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
