import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第二十二条（节选）　占用费、补偿费标准，按照自治区的有关规定执行。
单类引用要求核对
-/
def check_36fb88c595ba_22 : Rule :=
  ⟨"占用费、补偿费标准，", "按照自治区的有关规定", .regional, none, "执行"⟩
theorem rule_36fb88c595ba_22 (e : Evidence) :
    review check_36fb88c595ba_22 e = .conforms ↔ aligned check_36fb88c595ba_22 e :=
  aligned_iff check_36fb88c595ba_22 e
example : tests check_36fb88c595ba_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第十九条（节选）　侵占、截留或者挪用中小学、幼儿园建设资金的，由财政行政主管部门或者审计机关依照有关法律、法规的规定予以处罚。
两类引用要求核对
-/
def check_c2c3829f3f39_19 : Rule :=
  ⟨"侵占、截留或者挪用中小学、幼儿园建设资金的，由财政行政主管部门或者审计机关", "依照有关法律、法规的规定", .laws, (some .regulations), "予以处罚"⟩
theorem rule_c2c3829f3f39_19 (e : Evidence) :
    review check_c2c3829f3f39_19 e = .conforms ↔ aligned check_c2c3829f3f39_19 e :=
  aligned_iff check_c2c3829f3f39_19 e
example : tests check_c2c3829f3f39_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第四十九条（节选）　智能网联汽车在出租汽车行业应用的，按照国家、自治区相关规定管理。
两类引用要求核对
-/
def check_36f1bc958b6e_49 : Rule :=
  ⟨"智能网联汽车在出租汽车行业应用的，", "按照国家、自治区相关规定", .national, (some .regional), "管理"⟩
theorem rule_36f1bc958b6e_49 (e : Evidence) :
    review check_36f1bc958b6e_49 e = .conforms ↔ aligned check_36f1bc958b6e_49 e :=
  aligned_iff check_36f1bc958b6e_49 e
example : tests check_36f1bc958b6e_49 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第十三条（节选）　同一招标项目按照国家和自治区有关规定在其他媒介发布的交易信息，应当与内蒙古自治区公共资源交易网发布的信息一致。
两类引用要求核对
-/
def check_ec59706402f5_13 : Rule :=
  ⟨"同一招标项目", "按照国家和自治区有关规定", .national, (some .regional), "在其他媒介发布的交易信息，应当与内蒙古自治区公共资源交易网发布的信息一致"⟩
theorem rule_ec59706402f5_13 (e : Evidence) :
    review check_ec59706402f5_13 e = .conforms ↔ aligned check_ec59706402f5_13 e :=
  aligned_iff check_ec59706402f5_13 e
example : tests check_ec59706402f5_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第九条（节选）　地处洪涝、地震、滑坡等自然灾害易发地区的村庄、集镇，要按照国家有关规定在村庄集镇总体规划中制定相应的防灾措施。
单类引用要求核对
-/
def check_5da3b8f500b4_9 : Rule :=
  ⟨"地处洪涝、地震、滑坡等自然灾害易发地区的村庄、集镇，要", "按照国家有关规定", .national, none, "在村庄集镇总体规划中制定相应的防灾措施"⟩
theorem rule_5da3b8f500b4_9 (e : Evidence) :
    review check_5da3b8f500b4_9 e = .conforms ↔ aligned check_5da3b8f500b4_9 e :=
  aligned_iff check_5da3b8f500b4_9 e
example : tests check_5da3b8f500b4_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第三十三条（节选）　乡（镇）人民政府要按照国家有关规定，对村庄、集镇规划建设管理过程中形成的文件、图纸、资料等及时整理归档，妥善保管。
单类引用要求核对
-/
def check_5da3b8f500b4_33 : Rule :=
  ⟨"乡（镇）人民政府要", "按照国家有关规定", .national, none, "对村庄、集镇规划建设管理过程中形成的文件、图纸、资料等及时整理归档，妥善保管"⟩
theorem rule_5da3b8f500b4_33 (e : Evidence) :
    review check_5da3b8f500b4_33 e = .conforms ↔ aligned check_5da3b8f500b4_33 e :=
  aligned_iff check_5da3b8f500b4_33 e
example : tests check_5da3b8f500b4_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
