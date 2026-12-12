import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第十七条（节选）　经济技术贸易展览会、展销会、博览会、交易会、展示会等各类展会举办期间的专利保护、投诉、专利侵权纠纷处理，依照国家、省的有关规定执行。
两类引用要求核对
-/
def check_6ee21cddb671_17 : Rule :=
  ⟨"经济技术贸易展览会、展销会、博览会、交易会、展示会等各类展会举办期间的专利保护、投诉、专利侵权纠纷处理，", "依照国家、省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_6ee21cddb671_17 (e : Evidence) :
    review check_6ee21cddb671_17 e = .conforms ↔ aligned check_6ee21cddb671_17 e :=
  aligned_iff check_6ee21cddb671_17 e
example : tests check_6ee21cddb671_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第二条（节选）　公路、电力、邮政、电信、广播电视、道路交通安全、消防等社会公共设施的管理，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_cd6c3d1270a5_2 : Rule :=
  ⟨"公路、电力、邮政、电信、广播电视、道路交通安全、消防等社会公共设施的管理，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_cd6c3d1270a5_2 (e : Evidence) :
    review check_cd6c3d1270a5_2 e = .conforms ↔ aligned check_cd6c3d1270a5_2 e :=
  aligned_iff check_cd6c3d1270a5_2 e
example : tests check_cd6c3d1270a5_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第十六条（节选）　电力设施建设需要使用土地、海域以及涉及土地和房屋征收的，依照有关法律、法规规定办理。
两类引用要求核对
-/
def check_efe8b96558f0_16 : Rule :=
  ⟨"电力设施建设需要使用土地、海域以及涉及土地和房屋征收的，", "依照有关法律、法规规定", .laws, (some .regulations), "办理"⟩
theorem rule_efe8b96558f0_16 (e : Evidence) :
    review check_efe8b96558f0_16 e = .conforms ↔ aligned check_efe8b96558f0_16 e :=
  aligned_iff check_efe8b96558f0_16 e
example : tests check_efe8b96558f0_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《汕头市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f6d722fd
原文节选
第一条（节选）　为表彰和鼓励在本市经济建设、社会发展和对外交往等方面作出重大贡献的华侨、港澳台同胞、外国人士和其他市外人士，根据有关法律、法规的规定，结合本市实际，制定本办法。
两类引用要求核对
-/
def check_86be86dab0b2_1 : Rule :=
  ⟨"为表彰和鼓励在本市经济建设、社会发展和对外交往等方面作出重大贡献的华侨、港澳台同胞、外国人士和其他市外人士，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本办法"⟩
theorem rule_86be86dab0b2_1 (e : Evidence) :
    review check_86be86dab0b2_1 e = .conforms ↔ aligned check_86be86dab0b2_1 e :=
  aligned_iff check_86be86dab0b2_1 e
example : tests check_86be86dab0b2_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第二条（节选）　审计、监察、行政复议等专门监督活动，依照有关法律、法规的规定进行。
两类引用要求核对
-/
def check_b08768e9fe3f_2 : Rule :=
  ⟨"审计、监察、行政复议等专门监督活动，", "依照有关法律、法规的规定", .laws, (some .regulations), "进行"⟩
theorem rule_b08768e9fe3f_2 (e : Evidence) :
    review check_b08768e9fe3f_2 e = .conforms ↔ aligned check_b08768e9fe3f_2 e :=
  aligned_iff check_b08768e9fe3f_2 e
example : tests check_b08768e9fe3f_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
