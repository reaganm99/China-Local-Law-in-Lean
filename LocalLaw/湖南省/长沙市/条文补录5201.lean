import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第六条（节选）　城市建设档案馆负责接收勘测档案、规划档案、建设工程档案、建设基础资料及其他按照国家规定应当归档的城乡建设档案。
单类引用要求核对
-/
def check_f9d79e449f34_6 : Rule :=
  ⟨"城市建设档案馆负责接收勘测档案、规划档案、建设工程档案、建设基础资料及其他", "按照国家规定", .national, none, "应当归档的城乡建设档案"⟩
theorem rule_f9d79e449f34_6 (e : Evidence) :
    review check_f9d79e449f34_6 e = .conforms ↔ aligned check_f9d79e449f34_6 e :=
  aligned_iff check_f9d79e449f34_6 e
example : tests check_f9d79e449f34_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第十七条（节选）　擅自改变配套的中小学校、幼儿园土地使用性质的，非法占用中小学校、幼儿园用地的，由自然资源和规划行政部门依据有关法律法规的规定予以处罚。
两类引用要求核对
-/
def check_d68ae3c5c176_17 : Rule :=
  ⟨"擅自改变配套的中小学校、幼儿园土地使用性质的，非法占用中小学校、幼儿园用地的，由自然资源和规划行政部门", "依据有关法律法规的规定", .laws, (some .regulations), "予以处罚"⟩
theorem rule_d68ae3c5c176_17 (e : Evidence) :
    review check_d68ae3c5c176_17 e = .conforms ↔ aligned check_d68ae3c5c176_17 e :=
  aligned_iff check_d68ae3c5c176_17 e
example : tests check_d68ae3c5c176_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第二十六条（节选）　城市公共供水企业和自建设施对外供水的企业，应当严格按照国家规定，实行职工持证上岗制度。
单类引用要求核对
-/
def check_d905177eea96_26 : Rule :=
  ⟨"城市公共供水企业和自建设施对外供水的企业，应当严格", "按照国家规定", .national, none, "实行职工持证上岗制度"⟩
theorem rule_d905177eea96_26 (e : Evidence) :
    review check_d905177eea96_26 e = .conforms ↔ aligned check_d905177eea96_26 e :=
  aligned_iff check_d905177eea96_26 e
example : tests check_d905177eea96_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第三十二条（节选）　新建住宅项目配套建设的养老服务用房或者社区办公服务用房调整为居家养老服务用房的，按照国家、省相关规定提供给居家养老服务组织运营，具体办法由市民政行政主管部门制定。
两类引用要求核对
-/
def check_74641ee329ee_32 : Rule :=
  ⟨"新建住宅项目配套建设的养老服务用房或者社区办公服务用房调整为居家养老服务用房的，", "按照国家、省相关规定", .national, (some .provincial), "提供给居家养老服务组织运营，具体办法由市民政行政主管部门制定"⟩
theorem rule_74641ee329ee_32 (e : Evidence) :
    review check_74641ee329ee_32 e = .conforms ↔ aligned check_74641ee329ee_32 e :=
  aligned_iff check_74641ee329ee_32 e
example : tests check_74641ee329ee_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第三十一条（节选）　风景名胜资源有偿使用费的收取、使用和管理依照国家和省相关规定执行。
两类引用要求核对
-/
def check_169b04385274_31 : Rule :=
  ⟨"风景名胜资源有偿使用费的收取、使用和管理", "依照国家和省相关规定", .national, (some .provincial), "执行"⟩
theorem rule_169b04385274_31 (e : Evidence) :
    review check_169b04385274_31 e = .conforms ↔ aligned check_169b04385274_31 e :=
  aligned_iff check_169b04385274_31 e
example : tests check_169b04385274_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文节选
第二十五条（节选）　遇有高温、低温、雷电、暴雨、大风等灾害性天气，生产企业应当按照国家有关规定停止生产。
单类引用要求核对
-/
def check_414fb8b19e32_25 : Rule :=
  ⟨"遇有高温、低温、雷电、暴雨、大风等灾害性天气，生产企业应当", "按照国家有关规定", .national, none, "停止生产"⟩
theorem rule_414fb8b19e32_25 (e : Evidence) :
    review check_414fb8b19e32_25 e = .conforms ↔ aligned check_414fb8b19e32_25 e :=
  aligned_iff check_414fb8b19e32_25 e
example : tests check_414fb8b19e32_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长沙市知识产权保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcd34ba95530
原文节选
第一条（节选）　为了加强知识产权保护，激发创新活力，促进长沙高质量发展，根据有关法律法规规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_ca2a12bef409_1 : Rule :=
  ⟨"为了加强知识产权保护，激发创新活力，促进长沙高质量发展，", "根据有关法律法规规定", .laws, (some .regulations), "结合本市实际，制定本规定"⟩
theorem rule_ca2a12bef409_1 (e : Evidence) :
    review check_ca2a12bef409_1 e = .conforms ↔ aligned check_ca2a12bef409_1 e :=
  aligned_iff check_ca2a12bef409_1 e
example : tests check_ca2a12bef409_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
