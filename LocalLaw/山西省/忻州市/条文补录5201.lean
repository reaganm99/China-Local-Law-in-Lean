import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第九条（节选）　五台山风景名胜区内的各类建设项目及其建设活动，应当符合五台山风景名胜区规划的要求，并制定污染防治和水土保持方案，按照有关法律、法规的规定办结审批手续后，方可实施。
两类引用要求核对
-/
def check_0862ef7bf1b2_9 : Rule :=
  ⟨"五台山风景名胜区内的各类建设项目及其建设活动，应当符合五台山风景名胜区规划的要求，并制定污染防治和水土保持方案，", "按照有关法律、法规的规定", .laws, (some .regulations), "办结审批手续后，方可实施"⟩
theorem rule_0862ef7bf1b2_9 (e : Evidence) :
    review check_0862ef7bf1b2_9 e = .conforms ↔ aligned check_0862ef7bf1b2_9 e :=
  aligned_iff check_0862ef7bf1b2_9 e
example : tests check_0862ef7bf1b2_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第三十二条（节选）　地方性法规案的提出、审议和市人民代表大会选举产生的省人民代表大会代表的辞职、罢免以及出缺时的补选，依照有关法律法规的规定执行。
两类引用要求核对
-/
def check_8c9aadab148a_32 : Rule :=
  ⟨"地方性法规案的提出、审议和市人民代表大会选举产生的省人民代表大会代表的辞职、罢免以及出缺时的补选，", "依照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_8c9aadab148a_32 (e : Evidence) :
    review check_8c9aadab148a_32 e = .conforms ↔ aligned check_8c9aadab148a_32 e :=
  aligned_iff check_8c9aadab148a_32 e
example : tests check_8c9aadab148a_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第四十条（节选）　常务委员会组成人员的人选，市长、副市长的人选，市监察委员会主任、市中级人民法院院长和市人民检察院检察长的人选，由主席团或者代表依照有关法律规定提名。
单类引用要求核对
-/
def check_7984eee300de_40 : Rule :=
  ⟨"常务委员会组成人员的人选，市长、副市长的人选，市监察委员会主任、市中级人民法院院长和市人民检察院检察长的人选，由主席团或者代表", "依照有关法律规定", .laws, none, "提名"⟩
theorem rule_7984eee300de_40 (e : Evidence) :
    review check_7984eee300de_40 e = .conforms ↔ aligned check_7984eee300de_40 e :=
  aligned_iff check_7984eee300de_40 e
example : tests check_7984eee300de_40 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第二条（节选）　其中文物的保护，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_726f3aaf580b_2 : Rule :=
  ⟨"其中文物的保护，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_726f3aaf580b_2 (e : Evidence) :
    review check_726f3aaf580b_2 e = .conforms ↔ aligned check_726f3aaf580b_2 e :=
  aligned_iff check_726f3aaf580b_2 e
example : tests check_726f3aaf580b_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第八条（节选）　在保护和管理地热水资源工作中作出突出贡献的单位和个人，由市、县（市、区）人民政府按照国家和省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_dd9d1d476297_8 : Rule :=
  ⟨"在保护和管理地热水资源工作中作出突出贡献的单位和个人，由市、县（市、区）人民政府", "按照国家和省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_dd9d1d476297_8 (e : Evidence) :
    review check_dd9d1d476297_8 e = .conforms ↔ aligned check_dd9d1d476297_8 e :=
  aligned_iff check_dd9d1d476297_8 e
example : tests check_dd9d1d476297_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第三条（节选）　其他类型的电动车依照有关法律、法规的规定进行管理。
两类引用要求核对
-/
def check_b9a31a5a3abc_3 : Rule :=
  ⟨"其他类型的电动车", "依照有关法律、法规的规定", .laws, (some .regulations), "进行管理"⟩
theorem rule_b9a31a5a3abc_3 (e : Evidence) :
    review check_b9a31a5a3abc_3 e = .conforms ↔ aligned check_b9a31a5a3abc_3 e :=
  aligned_iff check_b9a31a5a3abc_3 e
example : tests check_b9a31a5a3abc_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
