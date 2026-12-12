import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第三十一条（节选）　开展城市更新活动涉及使用国有建设用地的，应当依法采取出让、租赁、先租后让等有偿使用或者划拨方式配置，采取有偿使用方式配置国有建设用地的，可以按照国家规定采用协议方式办理用地手续。
单类引用要求核对
-/
def check_bf961083adc0_31 : Rule :=
  ⟨"开展城市更新活动涉及使用国有建设用地的，应当依法采取出让、租赁、先租后让等有偿使用或者划拨方式配置，采取有偿使用方式配置国有建设用地的，可以", "按照国家规定", .national, none, "采用协议方式办理用地手续"⟩
theorem rule_bf961083adc0_31 (e : Evidence) :
    review check_bf961083adc0_31 e = .conforms ↔ aligned check_bf961083adc0_31 e :=
  aligned_iff check_bf961083adc0_31 e
example : tests check_bf961083adc0_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第二条（节选）　古树名木和森林、林地、林木的管理，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_841d63c6c2e1_2 : Rule :=
  ⟨"古树名木和森林、林地、林木的管理，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_841d63c6c2e1_2 (e : Evidence) :
    review check_841d63c6c2e1_2 e = .conforms ↔ aligned check_841d63c6c2e1_2 e :=
  aligned_iff check_841d63c6c2e1_2 e
example : tests check_841d63c6c2e1_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第二条（节选）　名城保护涉及文物、自然保护地、风景名胜区、古树名木、非物质文化遗产等的，按照有关法律、行政法规的规定执行。
两类引用要求核对
-/
def check_6b0a80e7f27c_2 : Rule :=
  ⟨"名城保护涉及文物、自然保护地、风景名胜区、古树名木、非物质文化遗产等的，", "按照有关法律、行政法规的规定", .laws, (some .administrative), "执行"⟩
theorem rule_6b0a80e7f27c_2 (e : Evidence) :
    review check_6b0a80e7f27c_2 e = .conforms ↔ aligned check_6b0a80e7f27c_2 e :=
  aligned_iff check_6b0a80e7f27c_2 e
example : tests check_6b0a80e7f27c_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
