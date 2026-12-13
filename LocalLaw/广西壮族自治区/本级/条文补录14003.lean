import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第九条（节选）　根据改革发展需要，授予园区管委会部分自治区级经济管理权限。
实际情况和需要核对
-/
def check_d28d182bb973_9 : Rule :=
  ⟨"", .record, .need, "根据改革发展需要", "授予园区管委会部分自治区级经济管理权限"⟩
theorem rule_d28d182bb973_9 (e : Evidence) :
    review check_d28d182bb973_9 e = .matched ↔ confirmed check_d28d182bb973_9 e :=
  matched_iff check_d28d182bb973_9 e
example : tests check_d28d182bb973_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第十条（节选）　农业环境监测机构按有关规定纳入环境监测网络，
明列依据与办理记录核对
-/
def check_38c2bb4ab0e1_10 : Rule :=
  ⟨"农业环境监测机构", .record, .rule, "按有关规定", "纳入环境监测网络"⟩
theorem rule_38c2bb4ab0e1_10 (e : Evidence) :
    review check_38c2bb4ab0e1_10 e = .matched ↔ confirmed check_38c2bb4ab0e1_10 e :=
  matched_iff check_38c2bb4ab0e1_10 e
example : tests check_38c2bb4ab0e1_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第六十五条（节选）　自治区按照服务建设中国—东盟命运共同体要求，构建面向东盟的国际信息通信枢纽和算力中心，
明列依据与办理记录核对
-/
def check_78b8edc354ce_65 : Rule :=
  ⟨"自治区", .record, .requirement, "按照服务建设中国—东盟命运共同体要求", "构建面向东盟的国际信息通信枢纽和算力中心"⟩
theorem rule_78b8edc354ce_65 (e : Evidence) :
    review check_78b8edc354ce_65 e = .matched ↔ confirmed check_78b8edc354ce_65 e :=
  matched_iff check_78b8edc354ce_65 e
example : tests check_78b8edc354ce_65 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第七条（节选）　对在气象灾害防御工作中做出突出贡献的单位和个人，按照国家有关规定给予表彰、奖励。
明列依据与办理记录核对
-/
def check_9f0c7729a1d4_7 : Rule :=
  ⟨"对在气象灾害防御工作中做出突出贡献的单位和个人，", .record, .rule, "按照国家有关规定", "给予表彰、奖励"⟩
theorem rule_9f0c7729a1d4_7 (e : Evidence) :
    review check_9f0c7729a1d4_7 e = .matched ↔ confirmed check_9f0c7729a1d4_7 e :=
  matched_iff check_9f0c7729a1d4_7 e
example : tests check_9f0c7729a1d4_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第十九条（节选）　行政机关、司法机关以及法律、法规授权或者受委托行使行政执法权的组织，应当按照各自职责，建立以案释法制度，
明列依据与办理记录核对
-/
def check_577d70d66d58_19 : Rule :=
  ⟨"行政机关、司法机关以及法律、法规授权或者受委托行使行政执法权的组织，", .duty, .division, "按照各自职责", "建立以案释法制度"⟩
theorem rule_577d70d66d58_19 (e : Evidence) :
    review check_577d70d66d58_19 e = .matched ↔ confirmed check_577d70d66d58_19 e :=
  matched_iff check_577d70d66d58_19 e
example : tests check_577d70d66d58_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第二十五条（节选）　渔业船舶必须按规定配备持有相应船员职务证书的人员，
明列依据与办理记录核对
-/
def check_ea0fab5e7bb2_25 : Rule :=
  ⟨"渔业船舶", .duty, .rule, "按规定", "配备持有相应船员职务证书的人员"⟩
theorem rule_ea0fab5e7bb2_25 (e : Evidence) :
    review check_ea0fab5e7bb2_25 e = .matched ↔ confirmed check_ea0fab5e7bb2_25 e :=
  matched_iff check_ea0fab5e7bb2_25 e
example : tests check_ea0fab5e7bb2_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第三十一条（节选）　对外开放港口的经营人和管理人应当按照有关规定履行港口设施保安义务，
明列依据与办理记录核对
-/
def check_e68db408a5d3_31 : Rule :=
  ⟨"对外开放港口的经营人和管理人", .duty, .rule, "按照有关规定", "履行港口设施保安义务"⟩
theorem rule_e68db408a5d3_31 (e : Evidence) :
    review check_e68db408a5d3_31 e = .matched ↔ confirmed check_e68db408a5d3_31 e :=
  matched_iff check_e68db408a5d3_31 e
example : tests check_e68db408a5d3_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第二十五条（节选）　邮寄、异地携带烟叶、烟草制品的数量按国家有关规定执行。
明列依据与办理记录核对
-/
def check_4d61dcf6cbba_25 : Rule :=
  ⟨"邮寄、异地携带烟叶、烟草制品的数量", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_4d61dcf6cbba_25 (e : Evidence) :
    review check_4d61dcf6cbba_25 e = .matched ↔ confirmed check_4d61dcf6cbba_25 e :=
  matched_iff check_4d61dcf6cbba_25 e
example : tests check_4d61dcf6cbba_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第三十二条（节选）　转让知识产权的，按照国家有关规定享受相关税收优惠。
明列依据与办理记录核对
-/
def check_ce6ed26cd901_32 : Rule :=
  ⟨"转让知识产权的，", .record, .rule, "按照国家有关规定", "享受相关税收优惠"⟩
theorem rule_ce6ed26cd901_32 (e : Evidence) :
    review check_ce6ed26cd901_32 e = .matched ↔ confirmed check_ce6ed26cd901_32 e :=
  matched_iff check_ce6ed26cd901_32 e
example : tests check_ce6ed26cd901_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第二十一条（节选）　其他文献、手稿、视听资料和有关实物，按照各级红色资源管理部门的要求，实施保护管理。
明列依据与办理记录核对
-/
def check_0e52eec342f2_21 : Rule :=
  ⟨"其他文献、手稿、视听资料和有关实物，", .record, .requirement, "按照各级红色资源管理部门的要求", "实施保护管理"⟩
theorem rule_0e52eec342f2_21 (e : Evidence) :
    review check_0e52eec342f2_21 e = .matched ↔ confirmed check_0e52eec342f2_21 e :=
  matched_iff check_0e52eec342f2_21 e
example : tests check_0e52eec342f2_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
