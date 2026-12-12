import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第七条（节选）　社会负担的人防工程建设经费应当按照国家规定执行。
单类引用要求核对
-/
def check_be37a6e5850b_7 : Rule :=
  ⟨"社会负担的人防工程建设经费应当", "按照国家规定", .national, none, "执行"⟩
theorem rule_be37a6e5850b_7 (e : Evidence) :
    review check_be37a6e5850b_7 e = .conforms ↔ aligned check_be37a6e5850b_7 e :=
  aligned_iff check_be37a6e5850b_7 e
example : tests check_be37a6e5850b_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第十一条（节选）　新建、改建或者扩建信息网络基础设施，应当符合信息网络基础设施建设专项规划要求，并按照国家有关规定办理相关手续。
单类引用要求核对
-/
def check_a29dac7b1305_11 : Rule :=
  ⟨"新建、改建或者扩建信息网络基础设施，应当符合信息网络基础设施建设专项规划要求，并", "按照国家有关规定", .national, none, "办理相关手续"⟩
theorem rule_a29dac7b1305_11 (e : Evidence) :
    review check_a29dac7b1305_11 e = .conforms ↔ aligned check_a29dac7b1305_11 e :=
  aligned_iff check_a29dac7b1305_11 e
example : tests check_a29dac7b1305_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《淄博市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1011b30c7
原文节选
第一条（节选）　为了控制吸烟的危害，保障公民身体健康，创造良好的公共场所环境条件，根据有关法律、法规的规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_42b3b55a88c7_1 : Rule :=
  ⟨"为了控制吸烟的危害，保障公民身体健康，创造良好的公共场所环境条件，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本规定"⟩
theorem rule_42b3b55a88c7_1 (e : Evidence) :
    review check_42b3b55a88c7_1 e = .conforms ↔ aligned check_42b3b55a88c7_1 e :=
  aligned_iff check_42b3b55a88c7_1 e
example : tests check_42b3b55a88c7_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，促进社会主义物质文明和精神文明建设，根据有关法律、法规的规定，结合本市实际情况，制定本办法。
两类引用要求核对
-/
def check_a8d377d02356_1 : Rule :=
  ⟨"为了加强城市市容和环境卫生管理，促进社会主义物质文明和精神文明建设，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际情况，制定本办法"⟩
theorem rule_a8d377d02356_1 (e : Evidence) :
    review check_a8d377d02356_1 e = .conforms ↔ aligned check_a8d377d02356_1 e :=
  aligned_iff check_a8d377d02356_1 e
example : tests check_a8d377d02356_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第九条（节选）　需要核定为全国重点文物保护单位和省级文物保护单位的，依照国家和省有关规定申报。
两类引用要求核对
-/
def check_da961abc1585_9 : Rule :=
  ⟨"需要核定为全国重点文物保护单位和省级文物保护单位的，", "依照国家和省有关规定", .national, (some .provincial), "申报"⟩
theorem rule_da961abc1585_9 (e : Evidence) :
    review check_da961abc1585_9 e = .conforms ↔ aligned check_da961abc1585_9 e :=
  aligned_iff check_da961abc1585_9 e
example : tests check_da961abc1585_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第十条（节选）　鼓励生产企业利用煤矸石、粉煤灰、炉渣、瓷粉、赤泥等工业废渣和河沙、淤泥、建筑垃圾等为原料生产新型墙体材料，并按照国家有关规定享受税收优惠。
单类引用要求核对
-/
def check_9dc7230bb69a_10 : Rule :=
  ⟨"鼓励生产企业利用煤矸石、粉煤灰、炉渣、瓷粉、赤泥等工业废渣和河沙、淤泥、建筑垃圾等为原料生产新型墙体材料，并", "按照国家有关规定", .national, none, "享受税收优惠"⟩
theorem rule_9dc7230bb69a_10 (e : Evidence) :
    review check_9dc7230bb69a_10 e = .conforms ↔ aligned check_9dc7230bb69a_10 e :=
  aligned_iff check_9dc7230bb69a_10 e
example : tests check_9dc7230bb69a_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第十八条（节选）　占用、征用林地，在林地内采石、挖沙等活动的，由用地单位和个人按照国家规定缴纳森林植被恢复费。
单类引用要求核对
-/
def check_bba5986f57b5_18 : Rule :=
  ⟨"占用、征用林地，在林地内采石、挖沙等活动的，由用地单位和个人", "按照国家规定", .national, none, "缴纳森林植被恢复费"⟩
theorem rule_bba5986f57b5_18 (e : Evidence) :
    review check_bba5986f57b5_18 e = .conforms ↔ aligned check_bba5986f57b5_18 e :=
  aligned_iff check_bba5986f57b5_18 e
example : tests check_bba5986f57b5_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第十八条（节选）　烟草专卖行政主管部门和有关部门依法没收的假冒伪劣、霉坏变质的烟草制品，应当由烟草专卖行政主管部门按照国家有关规定公开销毁。
单类引用要求核对
-/
def check_15b5ac0d291c_18 : Rule :=
  ⟨"烟草专卖行政主管部门和有关部门依法没收的假冒伪劣、霉坏变质的烟草制品，应当由烟草专卖行政主管部门", "按照国家有关规定", .national, none, "公开销毁"⟩
theorem rule_15b5ac0d291c_18 (e : Evidence) :
    review check_15b5ac0d291c_18 e = .conforms ↔ aligned check_15b5ac0d291c_18 e :=
  aligned_iff check_15b5ac0d291c_18 e
example : tests check_15b5ac0d291c_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第二条（节选）　饮用水水源的保护和管理，按照有关法律、法规规定执行。
两类引用要求核对
-/
def check_7b057df54041_2 : Rule :=
  ⟨"饮用水水源的保护和管理，", "按照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_7b057df54041_2 (e : Evidence) :
    review check_7b057df54041_2 e = .conforms ↔ aligned check_7b057df54041_2 e :=
  aligned_iff check_7b057df54041_2 e
example : tests check_7b057df54041_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
