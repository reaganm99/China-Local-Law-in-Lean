import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第十一条（节选）　符合国家和省规定要求的，可以使用农村集体建设用地建设养老服务设施。
条件许可行为
-/
def check_fa42ff21b7f9_11 : Rule := ⟨.may, some "符合国家和省规定要求的", none, "使用农村集体建设用地建设养老服务设施"⟩
theorem rule_fa42ff21b7f9_11 (x : Request) :
    basis check_fa42ff21b7f9_11 x = .allowed ↔ established check_fa42ff21b7f9_11 x :=
  basis_iff check_fa42ff21b7f9_11 x
example : tests check_fa42ff21b7f9_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第二十五条（节选）　农贸市场开办者、场内经营者有权拒绝摊派和违法收费。
主体权利行使
-/
def check_066b49700ce5_25 : Rule := ⟨.right, none, some "农贸市场开办者、场内经营者", "拒绝摊派和违法收费"⟩
theorem rule_066b49700ce5_25 (x : Request) :
    basis check_066b49700ce5_25 x = .entitled ↔ established check_066b49700ce5_25 x :=
  basis_iff check_066b49700ce5_25 x
example : tests check_066b49700ce5_25 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第三十八条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_f3d48d5c2350_38 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_f3d48d5c2350_38 (x : Request) :
    basis check_f3d48d5c2350_38 x = .allowed ↔ established check_f3d48d5c2350_38 x :=
  basis_iff check_f3d48d5c2350_38 x
example : tests check_f3d48d5c2350_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第七十四条（节选）　专门委员会、常务委员会工作机构可以组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_f3d48d5c2350_74 : Rule := ⟨.may, none, some "专门委员会、常务委员会工作机构", "组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_f3d48d5c2350_74 (x : Request) :
    basis check_f3d48d5c2350_74 x = .allowed ↔ established check_f3d48d5c2350_74 x :=
  basis_iff check_f3d48d5c2350_74 x
example : tests check_f3d48d5c2350_74 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第十四条（节选）　市人民政府可以根据本地具体情况制定严于国家规定的城市容貌标准。
主体许可行为
-/
def check_0159163edfa0_14 : Rule := ⟨.may, none, some "市人民政府", "根据本地具体情况制定严于国家规定的城市容貌标准"⟩
theorem rule_0159163edfa0_14 (x : Request) :
    basis check_0159163edfa0_14 x = .allowed ↔ established check_0159163edfa0_14 x :=
  basis_iff check_0159163edfa0_14 x
example : tests check_0159163edfa0_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第二十六条（节选）　有关单位可以组织文明督导员在车站、码头、机场、广场等公共场所开展文明行为监督、引导工作。
主体许可行为
-/
def check_f27d0c44ca15_26 : Rule := ⟨.may, none, some "有关单位", "组织文明督导员在车站、码头、机场、广场等公共场所开展文明行为监督、引导工作"⟩
theorem rule_f27d0c44ca15_26 (x : Request) :
    basis check_f27d0c44ca15_26 x = .allowed ↔ established check_f27d0c44ca15_26 x :=
  basis_iff check_f27d0c44ca15_26 x
example : tests check_f27d0c44ca15_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第七条（节选）　任何单位和个人有权举报违反海岛保护法律、法规或者破坏海岛生态的行为。
主体权利行使
-/
def check_6cff3ba4926c_7 : Rule := ⟨.right, none, some "任何单位和个人", "举报违反海岛保护法律、法规或者破坏海岛生态的行为"⟩
theorem rule_6cff3ba4926c_7 (x : Request) :
    basis check_6cff3ba4926c_7 x = .entitled ↔ established check_6cff3ba4926c_7 x :=
  basis_iff check_6cff3ba4926c_7 x
example : tests check_6cff3ba4926c_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第九条（节选）　沿海县级人民政府可以组织编制县域海岛保护规划、全国海岛保护规划确定的可利用无居民海岛的保护和利用规划。
主体许可行为
-/
def check_6cff3ba4926c_9 : Rule := ⟨.may, none, some "沿海县级人民政府", "组织编制县域海岛保护规划、全国海岛保护规划确定的可利用无居民海岛的保护和利用规划"⟩
theorem rule_6cff3ba4926c_9 (x : Request) :
    basis check_6cff3ba4926c_9 x = .allowed ↔ established check_6cff3ba4926c_9 x :=
  basis_iff check_6cff3ba4926c_9 x
example : tests check_6cff3ba4926c_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第十条（节选）　市市场监督管理（知识产权）部门可以依法委托具有管理公共事务职能的组织开展专利侵权纠纷行政裁决。
主体许可行为
-/
def check_6a915530506b_10 : Rule := ⟨.may, none, some "市市场监督管理（知识产权）部门", "依法委托具有管理公共事务职能的组织开展专利侵权纠纷行政裁决"⟩
theorem rule_6a915530506b_10 (x : Request) :
    basis check_6a915530506b_10 x = .allowed ↔ established check_6a915530506b_10 x :=
  basis_iff check_6a915530506b_10 x
example : tests check_6a915530506b_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第十六条（节选）　行政机关、人民调解组织、行业调解组织或者其他依法设立的调解组织调解达成具有民事合同性质协议的，当事人可以依法向人民法院申请司法确认。
条件许可行为
-/
def check_6a915530506b_16 : Rule := ⟨.may, some "行政机关、人民调解组织、行业调解组织或者其他依法设立的调解组织调解达成具有民事合同性质协议的", some "当事人", "依法向人民法院申请司法确认"⟩
theorem rule_6a915530506b_16 (x : Request) :
    basis check_6a915530506b_16 x = .allowed ↔ established check_6a915530506b_16 x :=
  basis_iff check_6a915530506b_16 x
example : tests check_6a915530506b_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
