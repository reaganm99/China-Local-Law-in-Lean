import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第八条（节选）　义乌试验区管委会行使省级、设区的市经济社会管理权限的具体目录和实施机构，应当向社会公布。
应为事项正反记录核对
-/
def check_f257573178d3_8 : Rule :=
  ⟨"义乌试验区管委会行使省级、设区的市经济社会管理权限的具体目录和实施机构，", .duty, "向社会公布"⟩
theorem rule_f257573178d3_8 (e : Evidence) :
    (review check_f257573178d3_8 e = present check_f257573178d3_8.mode ↔ eligible check_f257573178d3_8 e ∧
      e.confirms check_f257573178d3_8.conduct = .yes ∧ e.refutes check_f257573178d3_8.conduct = .no) ∧
    (review check_f257573178d3_8 e = absent check_f257573178d3_8.mode ↔ eligible check_f257573178d3_8 e ∧
      e.confirms check_f257573178d3_8.conduct = .no ∧ e.refutes check_f257573178d3_8.conduct = .yes) ∧
    (review check_f257573178d3_8 e = .conflict ↔ eligible check_f257573178d3_8 e ∧
      e.confirms check_f257573178d3_8.conduct = .yes ∧ e.refutes check_f257573178d3_8.conduct = .yes) :=
  outcomes check_f257573178d3_8 e
example : tests check_f257573178d3_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第十一条（节选）　对涉及经济社会发展、环境保护、保障公众身体健康和生命财产安全等重大发明专利技术的创造和运用，县级以上人民政府及财政、科技、发展和改革、经济和信息化等部门应当给予政策和资金支持。
应为事项正反记录核对
-/
def check_22d3c53fcb99_11 : Rule :=
  ⟨"对涉及经济社会发展、环境保护、保障公众身体健康和生命财产安全等重大发明专利技术的创造和运用，县级以上人民政府及财政、科技、发展和改革、经济和信息化等部门", .duty, "给予政策和资金支持"⟩
theorem rule_22d3c53fcb99_11 (e : Evidence) :
    (review check_22d3c53fcb99_11 e = present check_22d3c53fcb99_11.mode ↔ eligible check_22d3c53fcb99_11 e ∧
      e.confirms check_22d3c53fcb99_11.conduct = .yes ∧ e.refutes check_22d3c53fcb99_11.conduct = .no) ∧
    (review check_22d3c53fcb99_11 e = absent check_22d3c53fcb99_11.mode ↔ eligible check_22d3c53fcb99_11 e ∧
      e.confirms check_22d3c53fcb99_11.conduct = .no ∧ e.refutes check_22d3c53fcb99_11.conduct = .yes) ∧
    (review check_22d3c53fcb99_11 e = .conflict ↔ eligible check_22d3c53fcb99_11 e ∧
      e.confirms check_22d3c53fcb99_11.conduct = .yes ∧ e.refutes check_22d3c53fcb99_11.conduct = .yes) :=
  outcomes check_22d3c53fcb99_11 e
example : tests check_22d3c53fcb99_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第六条（节选）　村民委员会、农村集体经济组织应当在乡镇党委和村党组织的领导下，依法办理本村公共事务和公益事业，保障村民各项合法权益，维护村民在乡村振兴中的主体地位，调动村民的积极性、主动性、创造性。
应为事项正反记录核对
-/
def check_5ed8b659626d_6 : Rule :=
  ⟨"村民委员会、农村集体经济组织", .duty, "在乡镇党委和村党组织的领导下，依法办理本村公共事务和公益事业，保障村民各项合法权益，维护村民在乡村振兴中的主体地位，调动村民的积极性、主动性、创造性"⟩
theorem rule_5ed8b659626d_6 (e : Evidence) :
    (review check_5ed8b659626d_6 e = present check_5ed8b659626d_6.mode ↔ eligible check_5ed8b659626d_6 e ∧
      e.confirms check_5ed8b659626d_6.conduct = .yes ∧ e.refutes check_5ed8b659626d_6.conduct = .no) ∧
    (review check_5ed8b659626d_6 e = absent check_5ed8b659626d_6.mode ↔ eligible check_5ed8b659626d_6 e ∧
      e.confirms check_5ed8b659626d_6.conduct = .no ∧ e.refutes check_5ed8b659626d_6.conduct = .yes) ∧
    (review check_5ed8b659626d_6 e = .conflict ↔ eligible check_5ed8b659626d_6 e ∧
      e.confirms check_5ed8b659626d_6.conduct = .yes ∧ e.refutes check_5ed8b659626d_6.conduct = .yes) :=
  outcomes check_5ed8b659626d_6 e
example : tests check_5ed8b659626d_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第二十四条（节选）　管线运营单位应当定期维护，确保管线安全、整齐。
应为事项正反记录核对
-/
def check_5ed8b659626d_24 : Rule :=
  ⟨"管线运营单位", .duty, "定期维护，确保管线安全、整齐"⟩
theorem rule_5ed8b659626d_24 (e : Evidence) :
    (review check_5ed8b659626d_24 e = present check_5ed8b659626d_24.mode ↔ eligible check_5ed8b659626d_24 e ∧
      e.confirms check_5ed8b659626d_24.conduct = .yes ∧ e.refutes check_5ed8b659626d_24.conduct = .no) ∧
    (review check_5ed8b659626d_24 e = absent check_5ed8b659626d_24.mode ↔ eligible check_5ed8b659626d_24 e ∧
      e.confirms check_5ed8b659626d_24.conduct = .no ∧ e.refutes check_5ed8b659626d_24.conduct = .yes) ∧
    (review check_5ed8b659626d_24 e = .conflict ↔ eligible check_5ed8b659626d_24 e ∧
      e.confirms check_5ed8b659626d_24.conduct = .yes ∧ e.refutes check_5ed8b659626d_24.conduct = .yes) :=
  outcomes check_5ed8b659626d_24 e
example : tests check_5ed8b659626d_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第二十五条（节选）　交通建设工程依法由特许经营投资人自行施工的，应当由项目实施机构依法确定工程监理单位和交工、竣工验收检测单位。
应为事项正反记录核对
-/
def check_a0174035763a_25 : Rule :=
  ⟨"交通建设工程依法由特许经营投资人自行施工的，", .duty, "由项目实施机构依法确定工程监理单位和交工、竣工验收检测单位"⟩
theorem rule_a0174035763a_25 (e : Evidence) :
    (review check_a0174035763a_25 e = present check_a0174035763a_25.mode ↔ eligible check_a0174035763a_25 e ∧
      e.confirms check_a0174035763a_25.conduct = .yes ∧ e.refutes check_a0174035763a_25.conduct = .no) ∧
    (review check_a0174035763a_25 e = absent check_a0174035763a_25.mode ↔ eligible check_a0174035763a_25 e ∧
      e.confirms check_a0174035763a_25.conduct = .no ∧ e.refutes check_a0174035763a_25.conduct = .yes) ∧
    (review check_a0174035763a_25 e = .conflict ↔ eligible check_a0174035763a_25 e ∧
      e.confirms check_a0174035763a_25.conduct = .yes ∧ e.refutes check_a0174035763a_25.conduct = .yes) :=
  outcomes check_a0174035763a_25 e
example : tests check_a0174035763a_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第十一条（节选）　对属于上述情形的，向代表说明情况后，可以退回代表或者由代表修改完善后再次提交。
可选事项正反记录核对
-/
def check_79caa0aa885c_11 : Rule :=
  ⟨"对属于上述情形的，向代表说明情况后，", .choice, "退回代表或者由代表修改完善后再次提交"⟩
theorem rule_79caa0aa885c_11 (e : Evidence) :
    (review check_79caa0aa885c_11 e = present check_79caa0aa885c_11.mode ↔ eligible check_79caa0aa885c_11 e ∧
      e.confirms check_79caa0aa885c_11.conduct = .yes ∧ e.refutes check_79caa0aa885c_11.conduct = .no) ∧
    (review check_79caa0aa885c_11 e = absent check_79caa0aa885c_11.mode ↔ eligible check_79caa0aa885c_11 e ∧
      e.confirms check_79caa0aa885c_11.conduct = .no ∧ e.refutes check_79caa0aa885c_11.conduct = .yes) ∧
    (review check_79caa0aa885c_11 e = .conflict ↔ eligible check_79caa0aa885c_11 e ∧
      e.confirms check_79caa0aa885c_11.conduct = .yes ∧ e.refutes check_79caa0aa885c_11.conduct = .yes) :=
  outcomes check_79caa0aa885c_11 e
example : tests check_79caa0aa885c_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第八条（节选）　常务委员会会议举行前，省人民代表大会有关专门委员会、常务委员会有关工作机构和常务委员会组成人员，应当围绕议题开展调查研究。
应为事项正反记录核对
-/
def check_47248d851c8c_8 : Rule :=
  ⟨"常务委员会会议举行前，省人民代表大会有关专门委员会、常务委员会有关工作机构和常务委员会组成人员，", .duty, "围绕议题开展调查研究"⟩
theorem rule_47248d851c8c_8 (e : Evidence) :
    (review check_47248d851c8c_8 e = present check_47248d851c8c_8.mode ↔ eligible check_47248d851c8c_8 e ∧
      e.confirms check_47248d851c8c_8.conduct = .yes ∧ e.refutes check_47248d851c8c_8.conduct = .no) ∧
    (review check_47248d851c8c_8 e = absent check_47248d851c8c_8.mode ↔ eligible check_47248d851c8c_8 e ∧
      e.confirms check_47248d851c8c_8.conduct = .no ∧ e.refutes check_47248d851c8c_8.conduct = .yes) ∧
    (review check_47248d851c8c_8 e = .conflict ↔ eligible check_47248d851c8c_8 e ∧
      e.confirms check_47248d851c8c_8.conduct = .yes ∧ e.refutes check_47248d851c8c_8.conduct = .yes) :=
  outcomes check_47248d851c8c_8 e
example : tests check_47248d851c8c_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第十四条（节选）　常务委员会会议应当合理安排，保证必要的审议时间，提高议事质量和效率。
应为事项正反记录核对
-/
def check_47248d851c8c_14 : Rule :=
  ⟨"常务委员会会议", .duty, "合理安排，保证必要的审议时间，提高议事质量和效率"⟩
theorem rule_47248d851c8c_14 (e : Evidence) :
    (review check_47248d851c8c_14 e = present check_47248d851c8c_14.mode ↔ eligible check_47248d851c8c_14 e ∧
      e.confirms check_47248d851c8c_14.conduct = .yes ∧ e.refutes check_47248d851c8c_14.conduct = .no) ∧
    (review check_47248d851c8c_14 e = absent check_47248d851c8c_14.mode ↔ eligible check_47248d851c8c_14 e ∧
      e.confirms check_47248d851c8c_14.conduct = .no ∧ e.refutes check_47248d851c8c_14.conduct = .yes) ∧
    (review check_47248d851c8c_14 e = .conflict ↔ eligible check_47248d851c8c_14 e ∧
      e.confirms check_47248d851c8c_14.conduct = .yes ∧ e.refutes check_47248d851c8c_14.conduct = .yes) :=
  outcomes check_47248d851c8c_14 e
example : tests check_47248d851c8c_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第二十六条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院应当由省长、主任、院长、检察长向常务委员会会议报告工作。
应为事项正反记录核对
-/
def check_47248d851c8c_26 : Rule :=
  ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院", .duty, "由省长、主任、院长、检察长向常务委员会会议报告工作"⟩
theorem rule_47248d851c8c_26 (e : Evidence) :
    (review check_47248d851c8c_26 e = present check_47248d851c8c_26.mode ↔ eligible check_47248d851c8c_26 e ∧
      e.confirms check_47248d851c8c_26.conduct = .yes ∧ e.refutes check_47248d851c8c_26.conduct = .no) ∧
    (review check_47248d851c8c_26 e = absent check_47248d851c8c_26.mode ↔ eligible check_47248d851c8c_26 e ∧
      e.confirms check_47248d851c8c_26.conduct = .no ∧ e.refutes check_47248d851c8c_26.conduct = .yes) ∧
    (review check_47248d851c8c_26 e = .conflict ↔ eligible check_47248d851c8c_26 e ∧
      e.confirms check_47248d851c8c_26.conduct = .yes ∧ e.refutes check_47248d851c8c_26.conduct = .yes) :=
  outcomes check_47248d851c8c_26 e
example : tests check_47248d851c8c_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第八条（节选）　必要时，可以在会议举行前组织代表研读讨论法规草案。
可选事项正反记录核对
-/
def check_c378060d1ceb_8 : Rule :=
  ⟨"必要时，", .choice, "在会议举行前组织代表研读讨论法规草案"⟩
theorem rule_c378060d1ceb_8 (e : Evidence) :
    (review check_c378060d1ceb_8 e = present check_c378060d1ceb_8.mode ↔ eligible check_c378060d1ceb_8 e ∧
      e.confirms check_c378060d1ceb_8.conduct = .yes ∧ e.refutes check_c378060d1ceb_8.conduct = .no) ∧
    (review check_c378060d1ceb_8 e = absent check_c378060d1ceb_8.mode ↔ eligible check_c378060d1ceb_8 e ∧
      e.confirms check_c378060d1ceb_8.conduct = .no ∧ e.refutes check_c378060d1ceb_8.conduct = .yes) ∧
    (review check_c378060d1ceb_8 e = .conflict ↔ eligible check_c378060d1ceb_8 e ∧
      e.confirms check_c378060d1ceb_8.conduct = .yes ∧ e.refutes check_c378060d1ceb_8.conduct = .yes) :=
  outcomes check_c378060d1ceb_8 e
example : tests check_c378060d1ceb_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第八条（节选）　市场主体应当合规守法经营，恪守社会公德和商业道德，诚实守信，公平竞争，共同营造健康有序的营商环境。
应为事项正反记录核对
-/
def check_fd3f4ddfd8a6_8 : Rule :=
  ⟨"市场主体", .duty, "合规守法经营，恪守社会公德和商业道德，诚实守信，公平竞争，共同营造健康有序的营商环境"⟩
theorem rule_fd3f4ddfd8a6_8 (e : Evidence) :
    (review check_fd3f4ddfd8a6_8 e = present check_fd3f4ddfd8a6_8.mode ↔ eligible check_fd3f4ddfd8a6_8 e ∧
      e.confirms check_fd3f4ddfd8a6_8.conduct = .yes ∧ e.refutes check_fd3f4ddfd8a6_8.conduct = .no) ∧
    (review check_fd3f4ddfd8a6_8 e = absent check_fd3f4ddfd8a6_8.mode ↔ eligible check_fd3f4ddfd8a6_8 e ∧
      e.confirms check_fd3f4ddfd8a6_8.conduct = .no ∧ e.refutes check_fd3f4ddfd8a6_8.conduct = .yes) ∧
    (review check_fd3f4ddfd8a6_8 e = .conflict ↔ eligible check_fd3f4ddfd8a6_8 e ∧
      e.confirms check_fd3f4ddfd8a6_8.conduct = .yes ∧ e.refutes check_fd3f4ddfd8a6_8.conduct = .yes) :=
  outcomes check_fd3f4ddfd8a6_8 e
example : tests check_fd3f4ddfd8a6_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第九条（节选）　各地区、各部门应当结合实际，在法治框架内探索原创性、差异化的优化营商环境具体措施，推广行之有效的经验做法。
应为事项正反记录核对
-/
def check_fd3f4ddfd8a6_9 : Rule :=
  ⟨"各地区、各部门", .duty, "结合实际，在法治框架内探索原创性、差异化的优化营商环境具体措施，推广行之有效的经验做法"⟩
theorem rule_fd3f4ddfd8a6_9 (e : Evidence) :
    (review check_fd3f4ddfd8a6_9 e = present check_fd3f4ddfd8a6_9.mode ↔ eligible check_fd3f4ddfd8a6_9 e ∧
      e.confirms check_fd3f4ddfd8a6_9.conduct = .yes ∧ e.refutes check_fd3f4ddfd8a6_9.conduct = .no) ∧
    (review check_fd3f4ddfd8a6_9 e = absent check_fd3f4ddfd8a6_9.mode ↔ eligible check_fd3f4ddfd8a6_9 e ∧
      e.confirms check_fd3f4ddfd8a6_9.conduct = .no ∧ e.refutes check_fd3f4ddfd8a6_9.conduct = .yes) ∧
    (review check_fd3f4ddfd8a6_9 e = .conflict ↔ eligible check_fd3f4ddfd8a6_9 e ∧
      e.confirms check_fd3f4ddfd8a6_9.conduct = .yes ∧ e.refutes check_fd3f4ddfd8a6_9.conduct = .yes) :=
  outcomes check_fd3f4ddfd8a6_9 e
example : tests check_fd3f4ddfd8a6_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第二十六条（节选）　对依法不需要现场踏勘、现场核查、技术审查、听证论证、集体讨论的政务服务事项，有关部门应当在窗口受理后直接办结。
应为事项正反记录核对
-/
def check_fd3f4ddfd8a6_26 : Rule :=
  ⟨"对依法不需要现场踏勘、现场核查、技术审查、听证论证、集体讨论的政务服务事项，有关部门", .duty, "在窗口受理后直接办结"⟩
theorem rule_fd3f4ddfd8a6_26 (e : Evidence) :
    (review check_fd3f4ddfd8a6_26 e = present check_fd3f4ddfd8a6_26.mode ↔ eligible check_fd3f4ddfd8a6_26 e ∧
      e.confirms check_fd3f4ddfd8a6_26.conduct = .yes ∧ e.refutes check_fd3f4ddfd8a6_26.conduct = .no) ∧
    (review check_fd3f4ddfd8a6_26 e = absent check_fd3f4ddfd8a6_26.mode ↔ eligible check_fd3f4ddfd8a6_26 e ∧
      e.confirms check_fd3f4ddfd8a6_26.conduct = .no ∧ e.refutes check_fd3f4ddfd8a6_26.conduct = .yes) ∧
    (review check_fd3f4ddfd8a6_26 e = .conflict ↔ eligible check_fd3f4ddfd8a6_26 e ∧
      e.confirms check_fd3f4ddfd8a6_26.conduct = .yes ∧ e.refutes check_fd3f4ddfd8a6_26.conduct = .yes) :=
  outcomes check_fd3f4ddfd8a6_26 e
example : tests check_fd3f4ddfd8a6_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第三十二条（节选）　区域评估应当在土地供应前完成，评估结果向社会公开，并纳入相关部门管理依据。
应为事项正反记录核对
-/
def check_fd3f4ddfd8a6_32 : Rule :=
  ⟨"区域评估", .duty, "在土地供应前完成，评估结果向社会公开，并纳入相关部门管理依据"⟩
theorem rule_fd3f4ddfd8a6_32 (e : Evidence) :
    (review check_fd3f4ddfd8a6_32 e = present check_fd3f4ddfd8a6_32.mode ↔ eligible check_fd3f4ddfd8a6_32 e ∧
      e.confirms check_fd3f4ddfd8a6_32.conduct = .yes ∧ e.refutes check_fd3f4ddfd8a6_32.conduct = .no) ∧
    (review check_fd3f4ddfd8a6_32 e = absent check_fd3f4ddfd8a6_32.mode ↔ eligible check_fd3f4ddfd8a6_32 e ∧
      e.confirms check_fd3f4ddfd8a6_32.conduct = .no ∧ e.refutes check_fd3f4ddfd8a6_32.conduct = .yes) ∧
    (review check_fd3f4ddfd8a6_32 e = .conflict ↔ eligible check_fd3f4ddfd8a6_32 e ∧
      e.confirms check_fd3f4ddfd8a6_32.conduct = .yes ∧ e.refutes check_fd3f4ddfd8a6_32.conduct = .yes) :=
  outcomes check_fd3f4ddfd8a6_32 e
example : tests check_fd3f4ddfd8a6_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第五十五条（节选）　经济和信息化主管部门应当牵头建立政企沟通联系机制，听取中小微企业和行业协会、商会对政府工作的意见和建议，并及时向有关部门反馈，督促改进。
应为事项正反记录核对
-/
def check_11feac31dc92_55 : Rule :=
  ⟨"经济和信息化主管部门", .duty, "牵头建立政企沟通联系机制，听取中小微企业和行业协会、商会对政府工作的意见和建议，并及时向有关部门反馈，督促改进"⟩
theorem rule_11feac31dc92_55 (e : Evidence) :
    (review check_11feac31dc92_55 e = present check_11feac31dc92_55.mode ↔ eligible check_11feac31dc92_55 e ∧
      e.confirms check_11feac31dc92_55.conduct = .yes ∧ e.refutes check_11feac31dc92_55.conduct = .no) ∧
    (review check_11feac31dc92_55 e = absent check_11feac31dc92_55.mode ↔ eligible check_11feac31dc92_55 e ∧
      e.confirms check_11feac31dc92_55.conduct = .no ∧ e.refutes check_11feac31dc92_55.conduct = .yes) ∧
    (review check_11feac31dc92_55 e = .conflict ↔ eligible check_11feac31dc92_55 e ∧
      e.confirms check_11feac31dc92_55.conduct = .yes ∧ e.refutes check_11feac31dc92_55.conduct = .yes) :=
  outcomes check_11feac31dc92_55 e
example : tests check_11feac31dc92_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第二十一条（节选）　散装水泥管理机构应当对建设单位报告的有关情况及时进行检查、核实。
应为事项正反记录核对
-/
def check_dfafabc849dc_21 : Rule :=
  ⟨"散装水泥管理机构", .duty, "对建设单位报告的有关情况及时进行检查、核实"⟩
theorem rule_dfafabc849dc_21 (e : Evidence) :
    (review check_dfafabc849dc_21 e = present check_dfafabc849dc_21.mode ↔ eligible check_dfafabc849dc_21 e ∧
      e.confirms check_dfafabc849dc_21.conduct = .yes ∧ e.refutes check_dfafabc849dc_21.conduct = .no) ∧
    (review check_dfafabc849dc_21 e = absent check_dfafabc849dc_21.mode ↔ eligible check_dfafabc849dc_21 e ∧
      e.confirms check_dfafabc849dc_21.conduct = .no ∧ e.refutes check_dfafabc849dc_21.conduct = .yes) ∧
    (review check_dfafabc849dc_21 e = .conflict ↔ eligible check_dfafabc849dc_21 e ∧
      e.confirms check_dfafabc849dc_21.conduct = .yes ∧ e.refutes check_dfafabc849dc_21.conduct = .yes) :=
  outcomes check_dfafabc849dc_21 e
example : tests check_dfafabc849dc_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第四条（节选）　公布前，县级以上人民政府应当将清单草案予以公示，广泛征求专家和社会公众的意见。
应为事项正反记录核对
-/
def check_75335300d542_4 : Rule :=
  ⟨"公布前，县级以上人民政府", .duty, "将清单草案予以公示，广泛征求专家和社会公众的意见"⟩
theorem rule_75335300d542_4 (e : Evidence) :
    (review check_75335300d542_4 e = present check_75335300d542_4.mode ↔ eligible check_75335300d542_4 e ∧
      e.confirms check_75335300d542_4.conduct = .yes ∧ e.refutes check_75335300d542_4.conduct = .no) ∧
    (review check_75335300d542_4 e = absent check_75335300d542_4.mode ↔ eligible check_75335300d542_4 e ∧
      e.confirms check_75335300d542_4.conduct = .no ∧ e.refutes check_75335300d542_4.conduct = .yes) ∧
    (review check_75335300d542_4 e = .conflict ↔ eligible check_75335300d542_4 e ∧
      e.confirms check_75335300d542_4.conduct = .yes ∧ e.refutes check_75335300d542_4.conduct = .yes) :=
  outcomes check_75335300d542_4 e
example : tests check_75335300d542_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第二十一条（节选）　企业选择线下申报的，应当予以收件或者受理，并由收件或者受理单位协助企业录入在线平台。
应为事项正反记录核对
-/
def check_75335300d542_21 : Rule :=
  ⟨"企业选择线下申报的，", .duty, "予以收件或者受理，并由收件或者受理单位协助企业录入在线平台"⟩
theorem rule_75335300d542_21 (e : Evidence) :
    (review check_75335300d542_21 e = present check_75335300d542_21.mode ↔ eligible check_75335300d542_21 e ∧
      e.confirms check_75335300d542_21.conduct = .yes ∧ e.refutes check_75335300d542_21.conduct = .no) ∧
    (review check_75335300d542_21 e = absent check_75335300d542_21.mode ↔ eligible check_75335300d542_21 e ∧
      e.confirms check_75335300d542_21.conduct = .no ∧ e.refutes check_75335300d542_21.conduct = .yes) ∧
    (review check_75335300d542_21 e = .conflict ↔ eligible check_75335300d542_21 e ∧
      e.confirms check_75335300d542_21.conduct = .yes ∧ e.refutes check_75335300d542_21.conduct = .yes) :=
  outcomes check_75335300d542_21 e
example : tests check_75335300d542_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第三十六条（节选）　行政机关及其工作人员不得随意实施现场检查。
禁止事项正反记录核对
-/
def check_75335300d542_36 : Rule :=
  ⟨"行政机关及其工作人员", .ban, "随意实施现场检查"⟩
theorem rule_75335300d542_36 (e : Evidence) :
    (review check_75335300d542_36 e = present check_75335300d542_36.mode ↔ eligible check_75335300d542_36 e ∧
      e.confirms check_75335300d542_36.conduct = .yes ∧ e.refutes check_75335300d542_36.conduct = .no) ∧
    (review check_75335300d542_36 e = absent check_75335300d542_36.mode ↔ eligible check_75335300d542_36 e ∧
      e.confirms check_75335300d542_36.conduct = .no ∧ e.refutes check_75335300d542_36.conduct = .yes) ∧
    (review check_75335300d542_36 e = .conflict ↔ eligible check_75335300d542_36 e ∧
      e.confirms check_75335300d542_36.conduct = .yes ∧ e.refutes check_75335300d542_36.conduct = .yes) :=
  outcomes check_75335300d542_36 e
example : tests check_75335300d542_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第三十三条（节选）　国家机关的体育健身设施和由政府投资建设的体育专用设施，管理单位应当创造条件，利用法定节假日、假期和其他适当时间向公众开放。
应为事项正反记录核对
-/
def check_b7d210d21da6_33 : Rule :=
  ⟨"国家机关的体育健身设施和由政府投资建设的体育专用设施，管理单位", .duty, "创造条件，利用法定节假日、假期和其他适当时间向公众开放"⟩
theorem rule_b7d210d21da6_33 (e : Evidence) :
    (review check_b7d210d21da6_33 e = present check_b7d210d21da6_33.mode ↔ eligible check_b7d210d21da6_33 e ∧
      e.confirms check_b7d210d21da6_33.conduct = .yes ∧ e.refutes check_b7d210d21da6_33.conduct = .no) ∧
    (review check_b7d210d21da6_33 e = absent check_b7d210d21da6_33.mode ↔ eligible check_b7d210d21da6_33 e ∧
      e.confirms check_b7d210d21da6_33.conduct = .no ∧ e.refutes check_b7d210d21da6_33.conduct = .yes) ∧
    (review check_b7d210d21da6_33 e = .conflict ↔ eligible check_b7d210d21da6_33 e ∧
      e.confirms check_b7d210d21da6_33.conduct = .yes ∧ e.refutes check_b7d210d21da6_33.conduct = .yes) :=
  outcomes check_b7d210d21da6_33 e
example : tests check_b7d210d21da6_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第三十二条（节选）　省公共信用工作机构应当根据信用修复决定删除该不良信息或者对修复情况予以标注。
应为事项正反记录核对
-/
def check_9254a041d75b_32 : Rule :=
  ⟨"省公共信用工作机构", .duty, "根据信用修复决定删除该不良信息或者对修复情况予以标注"⟩
theorem rule_9254a041d75b_32 (e : Evidence) :
    (review check_9254a041d75b_32 e = present check_9254a041d75b_32.mode ↔ eligible check_9254a041d75b_32 e ∧
      e.confirms check_9254a041d75b_32.conduct = .yes ∧ e.refutes check_9254a041d75b_32.conduct = .no) ∧
    (review check_9254a041d75b_32 e = absent check_9254a041d75b_32.mode ↔ eligible check_9254a041d75b_32 e ∧
      e.confirms check_9254a041d75b_32.conduct = .no ∧ e.refutes check_9254a041d75b_32.conduct = .yes) ∧
    (review check_9254a041d75b_32 e = .conflict ↔ eligible check_9254a041d75b_32 e ∧
      e.confirms check_9254a041d75b_32.conduct = .yes ∧ e.refutes check_9254a041d75b_32.conduct = .yes) :=
  outcomes check_9254a041d75b_32 e
example : tests check_9254a041d75b_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第三条（节选）　农产品生产经营者应当依照法律、法规从事生产经营活动，保证农产品质量安全，诚信自律，接受社会监督，承担社会责任。
应为事项正反记录核对
-/
def check_4523d33a27a3_3 : Rule :=
  ⟨"农产品生产经营者", .duty, "依照法律、法规从事生产经营活动，保证农产品质量安全，诚信自律，接受社会监督，承担社会责任"⟩
theorem rule_4523d33a27a3_3 (e : Evidence) :
    (review check_4523d33a27a3_3 e = present check_4523d33a27a3_3.mode ↔ eligible check_4523d33a27a3_3 e ∧
      e.confirms check_4523d33a27a3_3.conduct = .yes ∧ e.refutes check_4523d33a27a3_3.conduct = .no) ∧
    (review check_4523d33a27a3_3 e = absent check_4523d33a27a3_3.mode ↔ eligible check_4523d33a27a3_3 e ∧
      e.confirms check_4523d33a27a3_3.conduct = .no ∧ e.refutes check_4523d33a27a3_3.conduct = .yes) ∧
    (review check_4523d33a27a3_3 e = .conflict ↔ eligible check_4523d33a27a3_3 e ∧
      e.confirms check_4523d33a27a3_3.conduct = .yes ∧ e.refutes check_4523d33a27a3_3.conduct = .yes) :=
  outcomes check_4523d33a27a3_3 e
example : tests check_4523d33a27a3_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第十条（节选）　留用地的使用应当符合城乡规划和土地利用总体规划。
应为事项正反记录核对
-/
def check_5d5bd3105c82_10 : Rule :=
  ⟨"留用地的使用", .duty, "符合城乡规划和土地利用总体规划"⟩
theorem rule_5d5bd3105c82_10 (e : Evidence) :
    (review check_5d5bd3105c82_10 e = present check_5d5bd3105c82_10.mode ↔ eligible check_5d5bd3105c82_10 e ∧
      e.confirms check_5d5bd3105c82_10.conduct = .yes ∧ e.refutes check_5d5bd3105c82_10.conduct = .no) ∧
    (review check_5d5bd3105c82_10 e = absent check_5d5bd3105c82_10.mode ↔ eligible check_5d5bd3105c82_10 e ∧
      e.confirms check_5d5bd3105c82_10.conduct = .no ∧ e.refutes check_5d5bd3105c82_10.conduct = .yes) ∧
    (review check_5d5bd3105c82_10 e = .conflict ↔ eligible check_5d5bd3105c82_10 e ∧
      e.confirms check_5d5bd3105c82_10.conduct = .yes ∧ e.refutes check_5d5bd3105c82_10.conduct = .yes) :=
  outcomes check_5d5bd3105c82_10 e
example : tests check_5d5bd3105c82_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第十九条（节选）　村集体经济组织对其独资、控股、参股的企业或者其他经济组织，应当通过制定、参与制定该企业或者其他经济组织章程的方式，建立权责明确的内部监督管理和风险控制制度，维护本集体经济组织及其成员的权益。
应为事项正反记录核对
-/
def check_5d5bd3105c82_19 : Rule :=
  ⟨"村集体经济组织对其独资、控股、参股的企业或者其他经济组织，", .duty, "通过制定、参与制定该企业或者其他经济组织章程的方式，建立权责明确的内部监督管理和风险控制制度，维护本集体经济组织及其成员的权益"⟩
theorem rule_5d5bd3105c82_19 (e : Evidence) :
    (review check_5d5bd3105c82_19 e = present check_5d5bd3105c82_19.mode ↔ eligible check_5d5bd3105c82_19 e ∧
      e.confirms check_5d5bd3105c82_19.conduct = .yes ∧ e.refutes check_5d5bd3105c82_19.conduct = .no) ∧
    (review check_5d5bd3105c82_19 e = absent check_5d5bd3105c82_19.mode ↔ eligible check_5d5bd3105c82_19 e ∧
      e.confirms check_5d5bd3105c82_19.conduct = .no ∧ e.refutes check_5d5bd3105c82_19.conduct = .yes) ∧
    (review check_5d5bd3105c82_19 e = .conflict ↔ eligible check_5d5bd3105c82_19 e ∧
      e.confirms check_5d5bd3105c82_19.conduct = .yes ∧ e.refutes check_5d5bd3105c82_19.conduct = .yes) :=
  outcomes check_5d5bd3105c82_19 e
example : tests check_5d5bd3105c82_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第四十四条（节选）　村集体经济组织因名称变更或者合并、分立等原因办理非交易性质的产权变更手续，县级以上人民政府及其有关部门应当免收产权变更登记的相关费用。
应为事项正反记录核对
-/
def check_5d5bd3105c82_44 : Rule :=
  ⟨"村集体经济组织因名称变更或者合并、分立等原因办理非交易性质的产权变更手续，县级以上人民政府及其有关部门", .duty, "免收产权变更登记的相关费用"⟩
theorem rule_5d5bd3105c82_44 (e : Evidence) :
    (review check_5d5bd3105c82_44 e = present check_5d5bd3105c82_44.mode ↔ eligible check_5d5bd3105c82_44 e ∧
      e.confirms check_5d5bd3105c82_44.conduct = .yes ∧ e.refutes check_5d5bd3105c82_44.conduct = .no) ∧
    (review check_5d5bd3105c82_44 e = absent check_5d5bd3105c82_44.mode ↔ eligible check_5d5bd3105c82_44 e ∧
      e.confirms check_5d5bd3105c82_44.conduct = .no ∧ e.refutes check_5d5bd3105c82_44.conduct = .yes) ∧
    (review check_5d5bd3105c82_44 e = .conflict ↔ eligible check_5d5bd3105c82_44 e ∧
      e.confirms check_5d5bd3105c82_44.conduct = .yes ∧ e.refutes check_5d5bd3105c82_44.conduct = .yes) :=
  outcomes check_5d5bd3105c82_44 e
example : tests check_5d5bd3105c82_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第九条（节选）　人力资源社会保障主管部门、司法行政部门和总工会应当定期对调解员开展业务培训。
应为事项正反记录核对
-/
def check_ab03911eb670_9 : Rule :=
  ⟨"人力资源社会保障主管部门、司法行政部门和总工会", .duty, "定期对调解员开展业务培训"⟩
theorem rule_ab03911eb670_9 (e : Evidence) :
    (review check_ab03911eb670_9 e = present check_ab03911eb670_9.mode ↔ eligible check_ab03911eb670_9 e ∧
      e.confirms check_ab03911eb670_9.conduct = .yes ∧ e.refutes check_ab03911eb670_9.conduct = .no) ∧
    (review check_ab03911eb670_9 e = absent check_ab03911eb670_9.mode ↔ eligible check_ab03911eb670_9 e ∧
      e.confirms check_ab03911eb670_9.conduct = .no ∧ e.refutes check_ab03911eb670_9.conduct = .yes) ∧
    (review check_ab03911eb670_9 e = .conflict ↔ eligible check_ab03911eb670_9 e ∧
      e.confirms check_ab03911eb670_9.conduct = .yes ∧ e.refutes check_ab03911eb670_9.conduct = .yes) :=
  outcomes check_ab03911eb670_9 e
example : tests check_ab03911eb670_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第三十七条（节选）　劳动者对终局裁决不服的，可以依法向人民法院提起诉讼。
可选事项正反记录核对
-/
def check_ab03911eb670_37 : Rule :=
  ⟨"劳动者对终局裁决不服的，", .choice, "依法向人民法院提起诉讼"⟩
theorem rule_ab03911eb670_37 (e : Evidence) :
    (review check_ab03911eb670_37 e = present check_ab03911eb670_37.mode ↔ eligible check_ab03911eb670_37 e ∧
      e.confirms check_ab03911eb670_37.conduct = .yes ∧ e.refutes check_ab03911eb670_37.conduct = .no) ∧
    (review check_ab03911eb670_37 e = absent check_ab03911eb670_37.mode ↔ eligible check_ab03911eb670_37 e ∧
      e.confirms check_ab03911eb670_37.conduct = .no ∧ e.refutes check_ab03911eb670_37.conduct = .yes) ∧
    (review check_ab03911eb670_37 e = .conflict ↔ eligible check_ab03911eb670_37 e ∧
      e.confirms check_ab03911eb670_37.conduct = .yes ∧ e.refutes check_ab03911eb670_37.conduct = .yes) :=
  outcomes check_ab03911eb670_37 e
example : tests check_ab03911eb670_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第六条（节选）　公民应当树立和践行对自己健康负责的健康管理理念，主动学习健康知识，提高健康素养，加强健康管理。
应为事项正反记录核对
-/
def check_52971fd3a364_6 : Rule :=
  ⟨"公民", .duty, "树立和践行对自己健康负责的健康管理理念，主动学习健康知识，提高健康素养，加强健康管理"⟩
theorem rule_52971fd3a364_6 (e : Evidence) :
    (review check_52971fd3a364_6 e = present check_52971fd3a364_6.mode ↔ eligible check_52971fd3a364_6 e ∧
      e.confirms check_52971fd3a364_6.conduct = .yes ∧ e.refutes check_52971fd3a364_6.conduct = .no) ∧
    (review check_52971fd3a364_6 e = absent check_52971fd3a364_6.mode ↔ eligible check_52971fd3a364_6 e ∧
      e.confirms check_52971fd3a364_6.conduct = .no ∧ e.refutes check_52971fd3a364_6.conduct = .yes) ∧
    (review check_52971fd3a364_6 e = .conflict ↔ eligible check_52971fd3a364_6 e ∧
      e.confirms check_52971fd3a364_6.conduct = .yes ∧ e.refutes check_52971fd3a364_6.conduct = .yes) :=
  outcomes check_52971fd3a364_6 e
example : tests check_52971fd3a364_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第五十一条（节选）　本条例施行前已设立的市县级历史文化保护区，符合规定条件的，所在地城市、县级人民政府可以申报历史文化街区、名镇、名村。
可选事项正反记录核对
-/
def check_40b7dda35bc5_51 : Rule :=
  ⟨"本条例施行前已设立的市县级历史文化保护区，符合规定条件的，所在地城市、县级人民政府", .choice, "申报历史文化街区、名镇、名村"⟩
theorem rule_40b7dda35bc5_51 (e : Evidence) :
    (review check_40b7dda35bc5_51 e = present check_40b7dda35bc5_51.mode ↔ eligible check_40b7dda35bc5_51 e ∧
      e.confirms check_40b7dda35bc5_51.conduct = .yes ∧ e.refutes check_40b7dda35bc5_51.conduct = .no) ∧
    (review check_40b7dda35bc5_51 e = absent check_40b7dda35bc5_51.mode ↔ eligible check_40b7dda35bc5_51 e ∧
      e.confirms check_40b7dda35bc5_51.conduct = .no ∧ e.refutes check_40b7dda35bc5_51.conduct = .yes) ∧
    (review check_40b7dda35bc5_51 e = .conflict ↔ eligible check_40b7dda35bc5_51 e ∧
      e.confirms check_40b7dda35bc5_51.conduct = .yes ∧ e.refutes check_40b7dda35bc5_51.conduct = .yes) :=
  outcomes check_40b7dda35bc5_51 e
example : tests check_40b7dda35bc5_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第三十七条（节选）　选举委员会应当向选民介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_9ec180083ac7_37 : Rule :=
  ⟨"选举委员会", .duty, "向选民介绍代表候选人的情况"⟩
theorem rule_9ec180083ac7_37 (e : Evidence) :
    (review check_9ec180083ac7_37 e = present check_9ec180083ac7_37.mode ↔ eligible check_9ec180083ac7_37 e ∧
      e.confirms check_9ec180083ac7_37.conduct = .yes ∧ e.refutes check_9ec180083ac7_37.conduct = .no) ∧
    (review check_9ec180083ac7_37 e = absent check_9ec180083ac7_37.mode ↔ eligible check_9ec180083ac7_37 e ∧
      e.confirms check_9ec180083ac7_37.conduct = .no ∧ e.refutes check_9ec180083ac7_37.conduct = .yes) ∧
    (review check_9ec180083ac7_37 e = .conflict ↔ eligible check_9ec180083ac7_37 e ∧
      e.confirms check_9ec180083ac7_37.conduct = .yes ∧ e.refutes check_9ec180083ac7_37.conduct = .yes) :=
  outcomes check_9ec180083ac7_37 e
example : tests check_9ec180083ac7_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文节选
第二十三条（节选）　本条例规定的各项行政执法监督制度，省人民政府可以制定具体办法。
可选事项正反记录核对
-/
def check_2df6c33edfb3_23 : Rule :=
  ⟨"本条例规定的各项行政执法监督制度，省人民政府", .choice, "制定具体办法"⟩
theorem rule_2df6c33edfb3_23 (e : Evidence) :
    (review check_2df6c33edfb3_23 e = present check_2df6c33edfb3_23.mode ↔ eligible check_2df6c33edfb3_23 e ∧
      e.confirms check_2df6c33edfb3_23.conduct = .yes ∧ e.refutes check_2df6c33edfb3_23.conduct = .no) ∧
    (review check_2df6c33edfb3_23 e = absent check_2df6c33edfb3_23.mode ↔ eligible check_2df6c33edfb3_23 e ∧
      e.confirms check_2df6c33edfb3_23.conduct = .no ∧ e.refutes check_2df6c33edfb3_23.conduct = .yes) ∧
    (review check_2df6c33edfb3_23 e = .conflict ↔ eligible check_2df6c33edfb3_23 e ∧
      e.confirms check_2df6c33edfb3_23.conduct = .yes ∧ e.refutes check_2df6c33edfb3_23.conduct = .yes) :=
  outcomes check_2df6c33edfb3_23 e
example : tests check_2df6c33edfb3_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第四十九条（节选）　常务委员会在实施监督中认为必要时，可以就相关事项作出决议。
可选事项正反记录核对
-/
def check_7dd7269b174e_49 : Rule :=
  ⟨"常务委员会在实施监督中认为必要时，", .choice, "就相关事项作出决议"⟩
theorem rule_7dd7269b174e_49 (e : Evidence) :
    (review check_7dd7269b174e_49 e = present check_7dd7269b174e_49.mode ↔ eligible check_7dd7269b174e_49 e ∧
      e.confirms check_7dd7269b174e_49.conduct = .yes ∧ e.refutes check_7dd7269b174e_49.conduct = .no) ∧
    (review check_7dd7269b174e_49 e = absent check_7dd7269b174e_49.mode ↔ eligible check_7dd7269b174e_49 e ∧
      e.confirms check_7dd7269b174e_49.conduct = .no ∧ e.refutes check_7dd7269b174e_49.conduct = .yes) ∧
    (review check_7dd7269b174e_49 e = .conflict ↔ eligible check_7dd7269b174e_49 e ∧
      e.confirms check_7dd7269b174e_49.conduct = .yes ∧ e.refutes check_7dd7269b174e_49.conduct = .yes) :=
  outcomes check_7dd7269b174e_49 e
example : tests check_7dd7269b174e_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第四十五条（节选）　在城镇建设用地范围内使用集体所有土地的建设项目，建设单位或者个人应当持建设项目批准、核准、备案文件，以及农村集体经济组织的书面同意意见向自然资源主管部门申请核发建设用地规划许可证。
应为事项正反记录核对
-/
def check_60cad60d0f0b_45 : Rule :=
  ⟨"在城镇建设用地范围内使用集体所有土地的建设项目，建设单位或者个人", .duty, "持建设项目批准、核准、备案文件，以及农村集体经济组织的书面同意意见向自然资源主管部门申请核发建设用地规划许可证"⟩
theorem rule_60cad60d0f0b_45 (e : Evidence) :
    (review check_60cad60d0f0b_45 e = present check_60cad60d0f0b_45.mode ↔ eligible check_60cad60d0f0b_45 e ∧
      e.confirms check_60cad60d0f0b_45.conduct = .yes ∧ e.refutes check_60cad60d0f0b_45.conduct = .no) ∧
    (review check_60cad60d0f0b_45 e = absent check_60cad60d0f0b_45.mode ↔ eligible check_60cad60d0f0b_45 e ∧
      e.confirms check_60cad60d0f0b_45.conduct = .no ∧ e.refutes check_60cad60d0f0b_45.conduct = .yes) ∧
    (review check_60cad60d0f0b_45 e = .conflict ↔ eligible check_60cad60d0f0b_45 e ∧
      e.confirms check_60cad60d0f0b_45.conduct = .yes ∧ e.refutes check_60cad60d0f0b_45.conduct = .yes) :=
  outcomes check_60cad60d0f0b_45 e
example : tests check_60cad60d0f0b_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第四十七条（节选）　建设单位或者个人应当按照核定的规划条件编制建设工程设计方案。
应为事项正反记录核对
-/
def check_60cad60d0f0b_47 : Rule :=
  ⟨"建设单位或者个人", .duty, "按照核定的规划条件编制建设工程设计方案"⟩
theorem rule_60cad60d0f0b_47 (e : Evidence) :
    (review check_60cad60d0f0b_47 e = present check_60cad60d0f0b_47.mode ↔ eligible check_60cad60d0f0b_47 e ∧
      e.confirms check_60cad60d0f0b_47.conduct = .yes ∧ e.refutes check_60cad60d0f0b_47.conduct = .no) ∧
    (review check_60cad60d0f0b_47 e = absent check_60cad60d0f0b_47.mode ↔ eligible check_60cad60d0f0b_47 e ∧
      e.confirms check_60cad60d0f0b_47.conduct = .no ∧ e.refutes check_60cad60d0f0b_47.conduct = .yes) ∧
    (review check_60cad60d0f0b_47 e = .conflict ↔ eligible check_60cad60d0f0b_47 e ∧
      e.confirms check_60cad60d0f0b_47.conduct = .yes ∧ e.refutes check_60cad60d0f0b_47.conduct = .yes) :=
  outcomes check_60cad60d0f0b_47 e
example : tests check_60cad60d0f0b_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第四十八条（节选）　相关主管部门应当通过全过程数字化管理，加强工程建设关键环节和重要节点的指导服务。
应为事项正反记录核对
-/
def check_60cad60d0f0b_48 : Rule :=
  ⟨"相关主管部门", .duty, "通过全过程数字化管理，加强工程建设关键环节和重要节点的指导服务"⟩
theorem rule_60cad60d0f0b_48 (e : Evidence) :
    (review check_60cad60d0f0b_48 e = present check_60cad60d0f0b_48.mode ↔ eligible check_60cad60d0f0b_48 e ∧
      e.confirms check_60cad60d0f0b_48.conduct = .yes ∧ e.refutes check_60cad60d0f0b_48.conduct = .no) ∧
    (review check_60cad60d0f0b_48 e = absent check_60cad60d0f0b_48.mode ↔ eligible check_60cad60d0f0b_48 e ∧
      e.confirms check_60cad60d0f0b_48.conduct = .no ∧ e.refutes check_60cad60d0f0b_48.conduct = .yes) ∧
    (review check_60cad60d0f0b_48 e = .conflict ↔ eligible check_60cad60d0f0b_48 e ∧
      e.confirms check_60cad60d0f0b_48.conduct = .yes ∧ e.refutes check_60cad60d0f0b_48.conduct = .yes) :=
  outcomes check_60cad60d0f0b_48 e
example : tests check_60cad60d0f0b_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第九条（节选）　地方政府规章实施满两年需要继续实施规章所规定的行政措施的，应当提请本级人民代表大会或者其常务委员会制定地方性法规。
应为事项正反记录核对
-/
def check_c36d7bfedabb_9 : Rule :=
  ⟨"地方政府规章实施满两年需要继续实施规章所规定的行政措施的，", .duty, "提请本级人民代表大会或者其常务委员会制定地方性法规"⟩
theorem rule_c36d7bfedabb_9 (e : Evidence) :
    (review check_c36d7bfedabb_9 e = present check_c36d7bfedabb_9.mode ↔ eligible check_c36d7bfedabb_9 e ∧
      e.confirms check_c36d7bfedabb_9.conduct = .yes ∧ e.refutes check_c36d7bfedabb_9.conduct = .no) ∧
    (review check_c36d7bfedabb_9 e = absent check_c36d7bfedabb_9.mode ↔ eligible check_c36d7bfedabb_9 e ∧
      e.confirms check_c36d7bfedabb_9.conduct = .no ∧ e.refutes check_c36d7bfedabb_9.conduct = .yes) ∧
    (review check_c36d7bfedabb_9 e = .conflict ↔ eligible check_c36d7bfedabb_9 e ∧
      e.confirms check_c36d7bfedabb_9.conduct = .yes ∧ e.refutes check_c36d7bfedabb_9.conduct = .yes) :=
  outcomes check_c36d7bfedabb_9 e
example : tests check_c36d7bfedabb_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第五十五条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_c36d7bfedabb_55 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_c36d7bfedabb_55 (e : Evidence) :
    (review check_c36d7bfedabb_55 e = present check_c36d7bfedabb_55.mode ↔ eligible check_c36d7bfedabb_55 e ∧
      e.confirms check_c36d7bfedabb_55.conduct = .yes ∧ e.refutes check_c36d7bfedabb_55.conduct = .no) ∧
    (review check_c36d7bfedabb_55 e = absent check_c36d7bfedabb_55.mode ↔ eligible check_c36d7bfedabb_55 e ∧
      e.confirms check_c36d7bfedabb_55.conduct = .no ∧ e.refutes check_c36d7bfedabb_55.conduct = .yes) ∧
    (review check_c36d7bfedabb_55 e = .conflict ↔ eligible check_c36d7bfedabb_55 e ∧
      e.confirms check_c36d7bfedabb_55.conduct = .yes ∧ e.refutes check_c36d7bfedabb_55.conduct = .yes) :=
  outcomes check_c36d7bfedabb_55 e
example : tests check_c36d7bfedabb_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第十五条（节选）　城市、县人民政府自然资源主管部门进行建设工程设计方案审查和竣工规划核实时，应当审核列入规划条件的城市景观风貌控制和引导要求的落实情况。
应为事项正反记录核对
-/
def check_13650b78b3d6_15 : Rule :=
  ⟨"城市、县人民政府自然资源主管部门进行建设工程设计方案审查和竣工规划核实时，", .duty, "审核列入规划条件的城市景观风貌控制和引导要求的落实情况"⟩
theorem rule_13650b78b3d6_15 (e : Evidence) :
    (review check_13650b78b3d6_15 e = present check_13650b78b3d6_15.mode ↔ eligible check_13650b78b3d6_15 e ∧
      e.confirms check_13650b78b3d6_15.conduct = .yes ∧ e.refutes check_13650b78b3d6_15.conduct = .no) ∧
    (review check_13650b78b3d6_15 e = absent check_13650b78b3d6_15.mode ↔ eligible check_13650b78b3d6_15 e ∧
      e.confirms check_13650b78b3d6_15.conduct = .no ∧ e.refutes check_13650b78b3d6_15.conduct = .yes) ∧
    (review check_13650b78b3d6_15 e = .conflict ↔ eligible check_13650b78b3d6_15 e ∧
      e.confirms check_13650b78b3d6_15.conduct = .yes ∧ e.refutes check_13650b78b3d6_15.conduct = .yes) :=
  outcomes check_13650b78b3d6_15 e
example : tests check_13650b78b3d6_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第二十四条（节选）　符合计划生育规定，在领取失业保险金期间或者领取失业保险金期满后的失业期间生育子女的，可以一次性领取相当于本人三个月失业保险金的补助。
可选事项正反记录核对
-/
def check_42b2993ab379_24 : Rule :=
  ⟨"符合计划生育规定，在领取失业保险金期间或者领取失业保险金期满后的失业期间生育子女的，", .choice, "一次性领取相当于本人三个月失业保险金的补助"⟩
theorem rule_42b2993ab379_24 (e : Evidence) :
    (review check_42b2993ab379_24 e = present check_42b2993ab379_24.mode ↔ eligible check_42b2993ab379_24 e ∧
      e.confirms check_42b2993ab379_24.conduct = .yes ∧ e.refutes check_42b2993ab379_24.conduct = .no) ∧
    (review check_42b2993ab379_24 e = absent check_42b2993ab379_24.mode ↔ eligible check_42b2993ab379_24 e ∧
      e.confirms check_42b2993ab379_24.conduct = .no ∧ e.refutes check_42b2993ab379_24.conduct = .yes) ∧
    (review check_42b2993ab379_24 e = .conflict ↔ eligible check_42b2993ab379_24 e ∧
      e.confirms check_42b2993ab379_24.conduct = .yes ∧ e.refutes check_42b2993ab379_24.conduct = .yes) :=
  outcomes check_42b2993ab379_24 e
example : tests check_42b2993ab379_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第四十条（节选）　婚姻登记机关应当提供婚前辅导、婚姻关系辅导、家庭关系辅导和离婚调适辅导等婚姻家庭辅导服务。
应为事项正反记录核对
-/
def check_a5c2b52a8d2a_40 : Rule :=
  ⟨"婚姻登记机关", .duty, "提供婚前辅导、婚姻关系辅导、家庭关系辅导和离婚调适辅导等婚姻家庭辅导服务"⟩
theorem rule_a5c2b52a8d2a_40 (e : Evidence) :
    (review check_a5c2b52a8d2a_40 e = present check_a5c2b52a8d2a_40.mode ↔ eligible check_a5c2b52a8d2a_40 e ∧
      e.confirms check_a5c2b52a8d2a_40.conduct = .yes ∧ e.refutes check_a5c2b52a8d2a_40.conduct = .no) ∧
    (review check_a5c2b52a8d2a_40 e = absent check_a5c2b52a8d2a_40.mode ↔ eligible check_a5c2b52a8d2a_40 e ∧
      e.confirms check_a5c2b52a8d2a_40.conduct = .no ∧ e.refutes check_a5c2b52a8d2a_40.conduct = .yes) ∧
    (review check_a5c2b52a8d2a_40 e = .conflict ↔ eligible check_a5c2b52a8d2a_40 e ∧
      e.confirms check_a5c2b52a8d2a_40.conduct = .yes ∧ e.refutes check_a5c2b52a8d2a_40.conduct = .yes) :=
  outcomes check_a5c2b52a8d2a_40 e
example : tests check_a5c2b52a8d2a_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第三十六条（节选）　代表担任县级以上的地方各级人民代表大会常务委员会、专门委员会、工作委员会组成人员以及乡、民族乡、镇的人民代表大会主席团组成人员的，其执行代表职务的时间，代表所在单位应当予以保证。
应为事项正反记录核对
-/
def check_476f77a6b93b_36 : Rule :=
  ⟨"代表担任县级以上的地方各级人民代表大会常务委员会、专门委员会、工作委员会组成人员以及乡、民族乡、镇的人民代表大会主席团组成人员的，其执行代表职务的时间，代表所在单位", .duty, "予以保证"⟩
theorem rule_476f77a6b93b_36 (e : Evidence) :
    (review check_476f77a6b93b_36 e = present check_476f77a6b93b_36.mode ↔ eligible check_476f77a6b93b_36 e ∧
      e.confirms check_476f77a6b93b_36.conduct = .yes ∧ e.refutes check_476f77a6b93b_36.conduct = .no) ∧
    (review check_476f77a6b93b_36 e = absent check_476f77a6b93b_36.mode ↔ eligible check_476f77a6b93b_36 e ∧
      e.confirms check_476f77a6b93b_36.conduct = .no ∧ e.refutes check_476f77a6b93b_36.conduct = .yes) ∧
    (review check_476f77a6b93b_36 e = .conflict ↔ eligible check_476f77a6b93b_36 e ∧
      e.confirms check_476f77a6b93b_36.conduct = .yes ∧ e.refutes check_476f77a6b93b_36.conduct = .yes) :=
  outcomes check_476f77a6b93b_36 e
example : tests check_476f77a6b93b_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第十四条（节选）　人力资源社会保障、网信、经济和信息化、交通运输、市场监督管理等部门应当指导新就业形态企业依法规范用工，建立健全集体协商机制，保障劳动者权益，并协助同级地方总工会指导和推动建立相关行业工会组织或者基层工会组织。
应为事项正反记录核对
-/
def check_685ed0246023_14 : Rule :=
  ⟨"人力资源社会保障、网信、经济和信息化、交通运输、市场监督管理等部门", .duty, "指导新就业形态企业依法规范用工，建立健全集体协商机制，保障劳动者权益，并协助同级地方总工会指导和推动建立相关行业工会组织或者基层工会组织"⟩
theorem rule_685ed0246023_14 (e : Evidence) :
    (review check_685ed0246023_14 e = present check_685ed0246023_14.mode ↔ eligible check_685ed0246023_14 e ∧
      e.confirms check_685ed0246023_14.conduct = .yes ∧ e.refutes check_685ed0246023_14.conduct = .no) ∧
    (review check_685ed0246023_14 e = absent check_685ed0246023_14.mode ↔ eligible check_685ed0246023_14 e ∧
      e.confirms check_685ed0246023_14.conduct = .no ∧ e.refutes check_685ed0246023_14.conduct = .yes) ∧
    (review check_685ed0246023_14 e = .conflict ↔ eligible check_685ed0246023_14 e ∧
      e.confirms check_685ed0246023_14.conduct = .yes ∧ e.refutes check_685ed0246023_14.conduct = .yes) :=
  outcomes check_685ed0246023_14 e
example : tests check_685ed0246023_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第三十九条（节选）　根据工会经费独立原则，工会应当独立建立银行账户，实行单独核算，建立预算、决算和经费审查监督制度。
应为事项正反记录核对
-/
def check_685ed0246023_39 : Rule :=
  ⟨"根据工会经费独立原则，工会", .duty, "独立建立银行账户，实行单独核算，建立预算、决算和经费审查监督制度"⟩
theorem rule_685ed0246023_39 (e : Evidence) :
    (review check_685ed0246023_39 e = present check_685ed0246023_39.mode ↔ eligible check_685ed0246023_39 e ∧
      e.confirms check_685ed0246023_39.conduct = .yes ∧ e.refutes check_685ed0246023_39.conduct = .no) ∧
    (review check_685ed0246023_39 e = absent check_685ed0246023_39.mode ↔ eligible check_685ed0246023_39 e ∧
      e.confirms check_685ed0246023_39.conduct = .no ∧ e.refutes check_685ed0246023_39.conduct = .yes) ∧
    (review check_685ed0246023_39 e = .conflict ↔ eligible check_685ed0246023_39 e ∧
      e.confirms check_685ed0246023_39.conduct = .yes ∧ e.refutes check_685ed0246023_39.conduct = .yes) :=
  outcomes check_685ed0246023_39 e
example : tests check_685ed0246023_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第二十一条（节选）　归侨、侨眷与境外亲友的通讯、往来，受法律保护，任何单位或者个人不得非法限制和干涉。
禁止事项正反记录核对
-/
def check_964c4b0f9b44_21 : Rule :=
  ⟨"归侨、侨眷与境外亲友的通讯、往来，受法律保护，任何单位或者个人", .ban, "非法限制和干涉"⟩
theorem rule_964c4b0f9b44_21 (e : Evidence) :
    (review check_964c4b0f9b44_21 e = present check_964c4b0f9b44_21.mode ↔ eligible check_964c4b0f9b44_21 e ∧
      e.confirms check_964c4b0f9b44_21.conduct = .yes ∧ e.refutes check_964c4b0f9b44_21.conduct = .no) ∧
    (review check_964c4b0f9b44_21 e = absent check_964c4b0f9b44_21.mode ↔ eligible check_964c4b0f9b44_21 e ∧
      e.confirms check_964c4b0f9b44_21.conduct = .no ∧ e.refutes check_964c4b0f9b44_21.conduct = .yes) ∧
    (review check_964c4b0f9b44_21 e = .conflict ↔ eligible check_964c4b0f9b44_21 e ∧
      e.confirms check_964c4b0f9b44_21.conduct = .yes ∧ e.refutes check_964c4b0f9b44_21.conduct = .yes) :=
  outcomes check_964c4b0f9b44_21 e
example : tests check_964c4b0f9b44_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第三十九条（节选）　农村社区布局规划应当考虑人口规模、地理条件、服务半径、资源配置等因素，合理确定社区范围和社区服务中心的设置。
应为事项正反记录核对
-/
def check_d911870738d1_39 : Rule :=
  ⟨"农村社区布局规划", .duty, "考虑人口规模、地理条件、服务半径、资源配置等因素，合理确定社区范围和社区服务中心的设置"⟩
theorem rule_d911870738d1_39 (e : Evidence) :
    (review check_d911870738d1_39 e = present check_d911870738d1_39.mode ↔ eligible check_d911870738d1_39 e ∧
      e.confirms check_d911870738d1_39.conduct = .yes ∧ e.refutes check_d911870738d1_39.conduct = .no) ∧
    (review check_d911870738d1_39 e = absent check_d911870738d1_39.mode ↔ eligible check_d911870738d1_39 e ∧
      e.confirms check_d911870738d1_39.conduct = .no ∧ e.refutes check_d911870738d1_39.conduct = .yes) ∧
    (review check_d911870738d1_39 e = .conflict ↔ eligible check_d911870738d1_39 e ∧
      e.confirms check_d911870738d1_39.conduct = .yes ∧ e.refutes check_d911870738d1_39.conduct = .yes) :=
  outcomes check_d911870738d1_39 e
example : tests check_d911870738d1_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第八条（节选）　赡养人的配偶和家庭其他成员应当支持和协助赡养人履行赡养义务。
应为事项正反记录核对
-/
def check_a606f180ae58_8 : Rule :=
  ⟨"赡养人的配偶和家庭其他成员", .duty, "支持和协助赡养人履行赡养义务"⟩
theorem rule_a606f180ae58_8 (e : Evidence) :
    (review check_a606f180ae58_8 e = present check_a606f180ae58_8.mode ↔ eligible check_a606f180ae58_8 e ∧
      e.confirms check_a606f180ae58_8.conduct = .yes ∧ e.refutes check_a606f180ae58_8.conduct = .no) ∧
    (review check_a606f180ae58_8 e = absent check_a606f180ae58_8.mode ↔ eligible check_a606f180ae58_8 e ∧
      e.confirms check_a606f180ae58_8.conduct = .no ∧ e.refutes check_a606f180ae58_8.conduct = .yes) ∧
    (review check_a606f180ae58_8 e = .conflict ↔ eligible check_a606f180ae58_8 e ∧
      e.confirms check_a606f180ae58_8.conduct = .yes ∧ e.refutes check_a606f180ae58_8.conduct = .yes) :=
  outcomes check_a606f180ae58_8 e
example : tests check_a606f180ae58_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第二十五条（节选）　集中供热的生产供应单位应当按照法律、法规规定和供需合同约定为用户安全、稳定供热。
应为事项正反记录核对
-/
def check_c8c53797ea94_25 : Rule :=
  ⟨"集中供热的生产供应单位", .duty, "按照法律、法规规定和供需合同约定为用户安全、稳定供热"⟩
theorem rule_c8c53797ea94_25 (e : Evidence) :
    (review check_c8c53797ea94_25 e = present check_c8c53797ea94_25.mode ↔ eligible check_c8c53797ea94_25 e ∧
      e.confirms check_c8c53797ea94_25.conduct = .yes ∧ e.refutes check_c8c53797ea94_25.conduct = .no) ∧
    (review check_c8c53797ea94_25 e = absent check_c8c53797ea94_25.mode ↔ eligible check_c8c53797ea94_25 e ∧
      e.confirms check_c8c53797ea94_25.conduct = .no ∧ e.refutes check_c8c53797ea94_25.conduct = .yes) ∧
    (review check_c8c53797ea94_25 e = .conflict ↔ eligible check_c8c53797ea94_25 e ∧
      e.confirms check_c8c53797ea94_25.conduct = .yes ∧ e.refutes check_c8c53797ea94_25.conduct = .yes) :=
  outcomes check_c8c53797ea94_25 e
example : tests check_c8c53797ea94_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第二条（节选）　审计工作应当坚持中国共产党的领导，立足经济监督定位，构建集中统一、全面覆盖、权威高效的审计监督体系。
应为事项正反记录核对
-/
def check_0c47ceb99515_2 : Rule :=
  ⟨"审计工作", .duty, "坚持中国共产党的领导，立足经济监督定位，构建集中统一、全面覆盖、权威高效的审计监督体系"⟩
theorem rule_0c47ceb99515_2 (e : Evidence) :
    (review check_0c47ceb99515_2 e = present check_0c47ceb99515_2.mode ↔ eligible check_0c47ceb99515_2 e ∧
      e.confirms check_0c47ceb99515_2.conduct = .yes ∧ e.refutes check_0c47ceb99515_2.conduct = .no) ∧
    (review check_0c47ceb99515_2 e = absent check_0c47ceb99515_2.mode ↔ eligible check_0c47ceb99515_2 e ∧
      e.confirms check_0c47ceb99515_2.conduct = .no ∧ e.refutes check_0c47ceb99515_2.conduct = .yes) ∧
    (review check_0c47ceb99515_2 e = .conflict ↔ eligible check_0c47ceb99515_2 e ∧
      e.confirms check_0c47ceb99515_2.conduct = .yes ∧ e.refutes check_0c47ceb99515_2.conduct = .yes) :=
  outcomes check_0c47ceb99515_2 e
example : tests check_0c47ceb99515_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第十六条（节选）　申请事项因提交材料不完整未被受理的，在申请材料完整以后，申请人可以在申请时限内再提出申请。
可选事项正反记录核对
-/
def check_01e6c2befb13_16 : Rule :=
  ⟨"申请事项因提交材料不完整未被受理的，在申请材料完整以后，申请人", .choice, "在申请时限内再提出申请"⟩
theorem rule_01e6c2befb13_16 (e : Evidence) :
    (review check_01e6c2befb13_16 e = present check_01e6c2befb13_16.mode ↔ eligible check_01e6c2befb13_16 e ∧
      e.confirms check_01e6c2befb13_16.conduct = .yes ∧ e.refutes check_01e6c2befb13_16.conduct = .no) ∧
    (review check_01e6c2befb13_16 e = absent check_01e6c2befb13_16.mode ↔ eligible check_01e6c2befb13_16 e ∧
      e.confirms check_01e6c2befb13_16.conduct = .no ∧ e.refutes check_01e6c2befb13_16.conduct = .yes) ∧
    (review check_01e6c2befb13_16 e = .conflict ↔ eligible check_01e6c2befb13_16 e ∧
      e.confirms check_01e6c2befb13_16.conduct = .yes ∧ e.refutes check_01e6c2befb13_16.conduct = .yes) :=
  outcomes check_01e6c2befb13_16 e
example : tests check_01e6c2befb13_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第三条（节选）　广播电视工作应当坚持为人民服务、为社会主义服务的方向，坚持正确的舆论导向，大力宣传爱国主义、集体主义、社会主义，弘扬优秀文化，丰富人民文化生活。
应为事项正反记录核对
-/
def check_572cf33c114c_3 : Rule :=
  ⟨"广播电视工作", .duty, "坚持为人民服务、为社会主义服务的方向，坚持正确的舆论导向，大力宣传爱国主义、集体主义、社会主义，弘扬优秀文化，丰富人民文化生活"⟩
theorem rule_572cf33c114c_3 (e : Evidence) :
    (review check_572cf33c114c_3 e = present check_572cf33c114c_3.mode ↔ eligible check_572cf33c114c_3 e ∧
      e.confirms check_572cf33c114c_3.conduct = .yes ∧ e.refutes check_572cf33c114c_3.conduct = .no) ∧
    (review check_572cf33c114c_3 e = absent check_572cf33c114c_3.mode ↔ eligible check_572cf33c114c_3 e ∧
      e.confirms check_572cf33c114c_3.conduct = .no ∧ e.refutes check_572cf33c114c_3.conduct = .yes) ∧
    (review check_572cf33c114c_3 e = .conflict ↔ eligible check_572cf33c114c_3 e ∧
      e.confirms check_572cf33c114c_3.conduct = .yes ∧ e.refutes check_572cf33c114c_3.conduct = .yes) :=
  outcomes check_572cf33c114c_3 e
example : tests check_572cf33c114c_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第二十九条（节选）　工程勘察、设计文件以及工程勘察设计单位持有的工程勘察、设计文件、专利、专有技术、计算机软件等知识产权受法律保护，其他任何单位和个人不得剽窃、抄袭或者擅自出售、转让、重复使用。
禁止事项正反记录核对
-/
def check_9a4dde59e5ff_29 : Rule :=
  ⟨"工程勘察、设计文件以及工程勘察设计单位持有的工程勘察、设计文件、专利、专有技术、计算机软件等知识产权受法律保护，其他任何单位和个人", .ban, "剽窃、抄袭或者擅自出售、转让、重复使用"⟩
theorem rule_9a4dde59e5ff_29 (e : Evidence) :
    (review check_9a4dde59e5ff_29 e = present check_9a4dde59e5ff_29.mode ↔ eligible check_9a4dde59e5ff_29 e ∧
      e.confirms check_9a4dde59e5ff_29.conduct = .yes ∧ e.refutes check_9a4dde59e5ff_29.conduct = .no) ∧
    (review check_9a4dde59e5ff_29 e = absent check_9a4dde59e5ff_29.mode ↔ eligible check_9a4dde59e5ff_29 e ∧
      e.confirms check_9a4dde59e5ff_29.conduct = .no ∧ e.refutes check_9a4dde59e5ff_29.conduct = .yes) ∧
    (review check_9a4dde59e5ff_29 e = .conflict ↔ eligible check_9a4dde59e5ff_29 e ∧
      e.confirms check_9a4dde59e5ff_29.conduct = .yes ∧ e.refutes check_9a4dde59e5ff_29.conduct = .yes) :=
  outcomes check_9a4dde59e5ff_29 e
example : tests check_9a4dde59e5ff_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第七条（节选）　省、设区的市人民政府征兵办公室应当按照国家划定的专业技术兵征集区，分配专业技术兵征集名额，做好专业技术兵征集工作。
应为事项正反记录核对
-/
def check_639556777e20_7 : Rule :=
  ⟨"省、设区的市人民政府征兵办公室", .duty, "按照国家划定的专业技术兵征集区，分配专业技术兵征集名额，做好专业技术兵征集工作"⟩
theorem rule_639556777e20_7 (e : Evidence) :
    (review check_639556777e20_7 e = present check_639556777e20_7.mode ↔ eligible check_639556777e20_7 e ∧
      e.confirms check_639556777e20_7.conduct = .yes ∧ e.refutes check_639556777e20_7.conduct = .no) ∧
    (review check_639556777e20_7 e = absent check_639556777e20_7.mode ↔ eligible check_639556777e20_7 e ∧
      e.confirms check_639556777e20_7.conduct = .no ∧ e.refutes check_639556777e20_7.conduct = .yes) ∧
    (review check_639556777e20_7 e = .conflict ↔ eligible check_639556777e20_7 e ∧
      e.confirms check_639556777e20_7.conduct = .yes ∧ e.refutes check_639556777e20_7.conduct = .yes) :=
  outcomes check_639556777e20_7 e
example : tests check_639556777e20_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第十条（节选）　施工单位应当按照设计单位出具的设计方案进行施工。
应为事项正反记录核对
-/
def check_3386188d33d6_10 : Rule :=
  ⟨"施工单位", .duty, "按照设计单位出具的设计方案进行施工"⟩
theorem rule_3386188d33d6_10 (e : Evidence) :
    (review check_3386188d33d6_10 e = present check_3386188d33d6_10.mode ↔ eligible check_3386188d33d6_10 e ∧
      e.confirms check_3386188d33d6_10.conduct = .yes ∧ e.refutes check_3386188d33d6_10.conduct = .no) ∧
    (review check_3386188d33d6_10 e = absent check_3386188d33d6_10.mode ↔ eligible check_3386188d33d6_10 e ∧
      e.confirms check_3386188d33d6_10.conduct = .no ∧ e.refutes check_3386188d33d6_10.conduct = .yes) ∧
    (review check_3386188d33d6_10 e = .conflict ↔ eligible check_3386188d33d6_10 e ∧
      e.confirms check_3386188d33d6_10.conduct = .yes ∧ e.refutes check_3386188d33d6_10.conduct = .yes) :=
  outcomes check_3386188d33d6_10 e
example : tests check_3386188d33d6_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第十七条（节选）　本省有关国家机关、企业事业单位、人民团体、社会组织应当依法为长三角一卡通应用管理提供信息系统对接和业务数据支持。
应为事项正反记录核对
-/
def check_5b730631ccdc_17 : Rule :=
  ⟨"本省有关国家机关、企业事业单位、人民团体、社会组织", .duty, "依法为长三角一卡通应用管理提供信息系统对接和业务数据支持"⟩
theorem rule_5b730631ccdc_17 (e : Evidence) :
    (review check_5b730631ccdc_17 e = present check_5b730631ccdc_17.mode ↔ eligible check_5b730631ccdc_17 e ∧
      e.confirms check_5b730631ccdc_17.conduct = .yes ∧ e.refutes check_5b730631ccdc_17.conduct = .no) ∧
    (review check_5b730631ccdc_17 e = absent check_5b730631ccdc_17.mode ↔ eligible check_5b730631ccdc_17 e ∧
      e.confirms check_5b730631ccdc_17.conduct = .no ∧ e.refutes check_5b730631ccdc_17.conduct = .yes) ∧
    (review check_5b730631ccdc_17 e = .conflict ↔ eligible check_5b730631ccdc_17 e ∧
      e.confirms check_5b730631ccdc_17.conduct = .yes ∧ e.refutes check_5b730631ccdc_17.conduct = .yes) :=
  outcomes check_5b730631ccdc_17 e
example : tests check_5b730631ccdc_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第三十三条（节选）　经营者应当在显著位置设置未成年人禁入、限入标志和相关行业主管部门的举报电话。
应为事项正反记录核对
-/
def check_ccccba7c81f0_33 : Rule :=
  ⟨"经营者", .duty, "在显著位置设置未成年人禁入、限入标志和相关行业主管部门的举报电话"⟩
theorem rule_ccccba7c81f0_33 (e : Evidence) :
    (review check_ccccba7c81f0_33 e = present check_ccccba7c81f0_33.mode ↔ eligible check_ccccba7c81f0_33 e ∧
      e.confirms check_ccccba7c81f0_33.conduct = .yes ∧ e.refutes check_ccccba7c81f0_33.conduct = .no) ∧
    (review check_ccccba7c81f0_33 e = absent check_ccccba7c81f0_33.mode ↔ eligible check_ccccba7c81f0_33 e ∧
      e.confirms check_ccccba7c81f0_33.conduct = .no ∧ e.refutes check_ccccba7c81f0_33.conduct = .yes) ∧
    (review check_ccccba7c81f0_33 e = .conflict ↔ eligible check_ccccba7c81f0_33 e ∧
      e.confirms check_ccccba7c81f0_33.conduct = .yes ∧ e.refutes check_ccccba7c81f0_33.conduct = .yes) :=
  outcomes check_ccccba7c81f0_33 e
example : tests check_ccccba7c81f0_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第二条（节选）　村民委员会成员和村党组织领导班子成员可以交叉任职。
可选事项正反记录核对
-/
def check_0a37f9b61e1a_2 : Rule :=
  ⟨"村民委员会成员和村党组织领导班子成员", .choice, "交叉任职"⟩
theorem rule_0a37f9b61e1a_2 (e : Evidence) :
    (review check_0a37f9b61e1a_2 e = present check_0a37f9b61e1a_2.mode ↔ eligible check_0a37f9b61e1a_2 e ∧
      e.confirms check_0a37f9b61e1a_2.conduct = .yes ∧ e.refutes check_0a37f9b61e1a_2.conduct = .no) ∧
    (review check_0a37f9b61e1a_2 e = absent check_0a37f9b61e1a_2.mode ↔ eligible check_0a37f9b61e1a_2 e ∧
      e.confirms check_0a37f9b61e1a_2.conduct = .no ∧ e.refutes check_0a37f9b61e1a_2.conduct = .yes) ∧
    (review check_0a37f9b61e1a_2 e = .conflict ↔ eligible check_0a37f9b61e1a_2 e ∧
      e.confirms check_0a37f9b61e1a_2.conduct = .yes ∧ e.refutes check_0a37f9b61e1a_2.conduct = .yes) :=
  outcomes check_0a37f9b61e1a_2 e
example : tests check_0a37f9b61e1a_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第三条（节选）　民营企业发展促进工作应当坚持竞争中性原则，保障民营企业与其他所有制企业依法平等使用资源要素，公开公平公正参与市场竞争，同等受到法律保护，实现权利平等、机会平等、规则平等。
应为事项正反记录核对
-/
def check_e1daa62f07b2_3 : Rule :=
  ⟨"民营企业发展促进工作", .duty, "坚持竞争中性原则，保障民营企业与其他所有制企业依法平等使用资源要素，公开公平公正参与市场竞争，同等受到法律保护，实现权利平等、机会平等、规则平等"⟩
theorem rule_e1daa62f07b2_3 (e : Evidence) :
    (review check_e1daa62f07b2_3 e = present check_e1daa62f07b2_3.mode ↔ eligible check_e1daa62f07b2_3 e ∧
      e.confirms check_e1daa62f07b2_3.conduct = .yes ∧ e.refutes check_e1daa62f07b2_3.conduct = .no) ∧
    (review check_e1daa62f07b2_3 e = absent check_e1daa62f07b2_3.mode ↔ eligible check_e1daa62f07b2_3 e ∧
      e.confirms check_e1daa62f07b2_3.conduct = .no ∧ e.refutes check_e1daa62f07b2_3.conduct = .yes) ∧
    (review check_e1daa62f07b2_3 e = .conflict ↔ eligible check_e1daa62f07b2_3 e ∧
      e.confirms check_e1daa62f07b2_3.conduct = .yes ∧ e.refutes check_e1daa62f07b2_3.conduct = .yes) :=
  outcomes check_e1daa62f07b2_3 e
example : tests check_e1daa62f07b2_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第二十二条（节选）　市场监督管理、交通运输等部门与人民银行派出机构应当加强协作，为民营企业动产担保融资提供便利。
应为事项正反记录核对
-/
def check_e1daa62f07b2_22 : Rule :=
  ⟨"市场监督管理、交通运输等部门与人民银行派出机构", .duty, "加强协作，为民营企业动产担保融资提供便利"⟩
theorem rule_e1daa62f07b2_22 (e : Evidence) :
    (review check_e1daa62f07b2_22 e = present check_e1daa62f07b2_22.mode ↔ eligible check_e1daa62f07b2_22 e ∧
      e.confirms check_e1daa62f07b2_22.conduct = .yes ∧ e.refutes check_e1daa62f07b2_22.conduct = .no) ∧
    (review check_e1daa62f07b2_22 e = absent check_e1daa62f07b2_22.mode ↔ eligible check_e1daa62f07b2_22 e ∧
      e.confirms check_e1daa62f07b2_22.conduct = .no ∧ e.refutes check_e1daa62f07b2_22.conduct = .yes) ∧
    (review check_e1daa62f07b2_22 e = .conflict ↔ eligible check_e1daa62f07b2_22 e ∧
      e.confirms check_e1daa62f07b2_22.conduct = .yes ∧ e.refutes check_e1daa62f07b2_22.conduct = .yes) :=
  outcomes check_e1daa62f07b2_22 e
example : tests check_e1daa62f07b2_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第二十三条（节选）　船员在一个记分周期内累积记分达到规定分值的，应当参加水上交通安全法律、法规、规章的学习并接受考试。
应为事项正反记录核对
-/
def check_b99909327e05_23 : Rule :=
  ⟨"船员在一个记分周期内累积记分达到规定分值的，", .duty, "参加水上交通安全法律、法规、规章的学习并接受考试"⟩
theorem rule_b99909327e05_23 (e : Evidence) :
    (review check_b99909327e05_23 e = present check_b99909327e05_23.mode ↔ eligible check_b99909327e05_23 e ∧
      e.confirms check_b99909327e05_23.conduct = .yes ∧ e.refutes check_b99909327e05_23.conduct = .no) ∧
    (review check_b99909327e05_23 e = absent check_b99909327e05_23.mode ↔ eligible check_b99909327e05_23 e ∧
      e.confirms check_b99909327e05_23.conduct = .no ∧ e.refutes check_b99909327e05_23.conduct = .yes) ∧
    (review check_b99909327e05_23 e = .conflict ↔ eligible check_b99909327e05_23 e ∧
      e.confirms check_b99909327e05_23.conduct = .yes ∧ e.refutes check_b99909327e05_23.conduct = .yes) :=
  outcomes check_b99909327e05_23 e
example : tests check_b99909327e05_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第二十五条（节选）　船舶航行时，船员在没有护栏的甲板上作业的，应当穿着救生衣。
应为事项正反记录核对
-/
def check_b99909327e05_25 : Rule :=
  ⟨"船舶航行时，船员在没有护栏的甲板上作业的，", .duty, "穿着救生衣"⟩
theorem rule_b99909327e05_25 (e : Evidence) :
    (review check_b99909327e05_25 e = present check_b99909327e05_25.mode ↔ eligible check_b99909327e05_25 e ∧
      e.confirms check_b99909327e05_25.conduct = .yes ∧ e.refutes check_b99909327e05_25.conduct = .no) ∧
    (review check_b99909327e05_25 e = absent check_b99909327e05_25.mode ↔ eligible check_b99909327e05_25 e ∧
      e.confirms check_b99909327e05_25.conduct = .no ∧ e.refutes check_b99909327e05_25.conduct = .yes) ∧
    (review check_b99909327e05_25 e = .conflict ↔ eligible check_b99909327e05_25 e ∧
      e.confirms check_b99909327e05_25.conduct = .yes ∧ e.refutes check_b99909327e05_25.conduct = .yes) :=
  outcomes check_b99909327e05_25 e
example : tests check_b99909327e05_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第二十二条（节选）　法律援助人员依法进行调查取证，有关单位、个人应当提供便利。
应为事项正反记录核对
-/
def check_8bd008931384_22 : Rule :=
  ⟨"法律援助人员依法进行调查取证，有关单位、个人", .duty, "提供便利"⟩
theorem rule_8bd008931384_22 (e : Evidence) :
    (review check_8bd008931384_22 e = present check_8bd008931384_22.mode ↔ eligible check_8bd008931384_22 e ∧
      e.confirms check_8bd008931384_22.conduct = .yes ∧ e.refutes check_8bd008931384_22.conduct = .no) ∧
    (review check_8bd008931384_22 e = absent check_8bd008931384_22.mode ↔ eligible check_8bd008931384_22 e ∧
      e.confirms check_8bd008931384_22.conduct = .no ∧ e.refutes check_8bd008931384_22.conduct = .yes) ∧
    (review check_8bd008931384_22 e = .conflict ↔ eligible check_8bd008931384_22 e ∧
      e.confirms check_8bd008931384_22.conduct = .yes ∧ e.refutes check_8bd008931384_22.conduct = .yes) :=
  outcomes check_8bd008931384_22 e
example : tests check_8bd008931384_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第三十三条（节选）　海域使用权期限届满，海域使用权人需要继续使用海域的，应当在期限届满两个月前向原批准用海的人民政府申请续期。
应为事项正反记录核对
-/
def check_9f30a973ea2c_33 : Rule :=
  ⟨"海域使用权期限届满，海域使用权人需要继续使用海域的，", .duty, "在期限届满两个月前向原批准用海的人民政府申请续期"⟩
theorem rule_9f30a973ea2c_33 (e : Evidence) :
    (review check_9f30a973ea2c_33 e = present check_9f30a973ea2c_33.mode ↔ eligible check_9f30a973ea2c_33 e ∧
      e.confirms check_9f30a973ea2c_33.conduct = .yes ∧ e.refutes check_9f30a973ea2c_33.conduct = .no) ∧
    (review check_9f30a973ea2c_33 e = absent check_9f30a973ea2c_33.mode ↔ eligible check_9f30a973ea2c_33 e ∧
      e.confirms check_9f30a973ea2c_33.conduct = .no ∧ e.refutes check_9f30a973ea2c_33.conduct = .yes) ∧
    (review check_9f30a973ea2c_33 e = .conflict ↔ eligible check_9f30a973ea2c_33 e ∧
      e.confirms check_9f30a973ea2c_33.conduct = .yes ∧ e.refutes check_9f30a973ea2c_33.conduct = .yes) :=
  outcomes check_9f30a973ea2c_33 e
example : tests check_9f30a973ea2c_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第三十五条（节选）　因公共利益或者国家安全的需要，原批准用海的人民政府依法提前收回海域使用权的，应当依法给予海域使用权人相应的补偿。
应为事项正反记录核对
-/
def check_9f30a973ea2c_35 : Rule :=
  ⟨"因公共利益或者国家安全的需要，原批准用海的人民政府依法提前收回海域使用权的，", .duty, "依法给予海域使用权人相应的补偿"⟩
theorem rule_9f30a973ea2c_35 (e : Evidence) :
    (review check_9f30a973ea2c_35 e = present check_9f30a973ea2c_35.mode ↔ eligible check_9f30a973ea2c_35 e ∧
      e.confirms check_9f30a973ea2c_35.conduct = .yes ∧ e.refutes check_9f30a973ea2c_35.conduct = .no) ∧
    (review check_9f30a973ea2c_35 e = absent check_9f30a973ea2c_35.mode ↔ eligible check_9f30a973ea2c_35 e ∧
      e.confirms check_9f30a973ea2c_35.conduct = .no ∧ e.refutes check_9f30a973ea2c_35.conduct = .yes) ∧
    (review check_9f30a973ea2c_35 e = .conflict ↔ eligible check_9f30a973ea2c_35 e ∧
      e.confirms check_9f30a973ea2c_35.conduct = .yes ∧ e.refutes check_9f30a973ea2c_35.conduct = .yes) :=
  outcomes check_9f30a973ea2c_35 e
example : tests check_9f30a973ea2c_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第十三条（节选）　燃气事业发展应当引入市场机制，鼓励非国有资本参与燃气事业投资建设。
应为事项正反记录核对
-/
def check_f8c3d578aea2_13 : Rule :=
  ⟨"燃气事业发展", .duty, "引入市场机制，鼓励非国有资本参与燃气事业投资建设"⟩
theorem rule_f8c3d578aea2_13 (e : Evidence) :
    (review check_f8c3d578aea2_13 e = present check_f8c3d578aea2_13.mode ↔ eligible check_f8c3d578aea2_13 e ∧
      e.confirms check_f8c3d578aea2_13.conduct = .yes ∧ e.refutes check_f8c3d578aea2_13.conduct = .no) ∧
    (review check_f8c3d578aea2_13 e = absent check_f8c3d578aea2_13.mode ↔ eligible check_f8c3d578aea2_13 e ∧
      e.confirms check_f8c3d578aea2_13.conduct = .no ∧ e.refutes check_f8c3d578aea2_13.conduct = .yes) ∧
    (review check_f8c3d578aea2_13 e = .conflict ↔ eligible check_f8c3d578aea2_13 e ∧
      e.confirms check_f8c3d578aea2_13.conduct = .yes ∧ e.refutes check_f8c3d578aea2_13.conduct = .yes) :=
  outcomes check_f8c3d578aea2_13 e
example : tests check_f8c3d578aea2_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第二十一条（节选）　物业买受人在与建设单位签订物业买卖合同时，应当对遵守临时管理规约予以书面承诺。
应为事项正反记录核对
-/
def check_5c9164b4ade8_21 : Rule :=
  ⟨"物业买受人在与建设单位签订物业买卖合同时，", .duty, "对遵守临时管理规约予以书面承诺"⟩
theorem rule_5c9164b4ade8_21 (e : Evidence) :
    (review check_5c9164b4ade8_21 e = present check_5c9164b4ade8_21.mode ↔ eligible check_5c9164b4ade8_21 e ∧
      e.confirms check_5c9164b4ade8_21.conduct = .yes ∧ e.refutes check_5c9164b4ade8_21.conduct = .no) ∧
    (review check_5c9164b4ade8_21 e = absent check_5c9164b4ade8_21.mode ↔ eligible check_5c9164b4ade8_21 e ∧
      e.confirms check_5c9164b4ade8_21.conduct = .no ∧ e.refutes check_5c9164b4ade8_21.conduct = .yes) ∧
    (review check_5c9164b4ade8_21 e = .conflict ↔ eligible check_5c9164b4ade8_21 e ∧
      e.confirms check_5c9164b4ade8_21.conduct = .yes ∧ e.refutes check_5c9164b4ade8_21.conduct = .yes) :=
  outcomes check_5c9164b4ade8_21 e
example : tests check_5c9164b4ade8_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第十六条（节选）　储能发展应当根据提高电力系统调节能力的要求，结合地区资源优势合理布局抽水蓄能电站和各类新型储能项目，引导储能安全、有序、市场化发展。
应为事项正反记录核对
-/
def check_db3c70e51283_16 : Rule :=
  ⟨"储能发展", .duty, "根据提高电力系统调节能力的要求，结合地区资源优势合理布局抽水蓄能电站和各类新型储能项目，引导储能安全、有序、市场化发展"⟩
theorem rule_db3c70e51283_16 (e : Evidence) :
    (review check_db3c70e51283_16 e = present check_db3c70e51283_16.mode ↔ eligible check_db3c70e51283_16 e ∧
      e.confirms check_db3c70e51283_16.conduct = .yes ∧ e.refutes check_db3c70e51283_16.conduct = .no) ∧
    (review check_db3c70e51283_16 e = absent check_db3c70e51283_16.mode ↔ eligible check_db3c70e51283_16 e ∧
      e.confirms check_db3c70e51283_16.conduct = .no ∧ e.refutes check_db3c70e51283_16.conduct = .yes) ∧
    (review check_db3c70e51283_16 e = .conflict ↔ eligible check_db3c70e51283_16 e ∧
      e.confirms check_db3c70e51283_16.conduct = .yes ∧ e.refutes check_db3c70e51283_16.conduct = .yes) :=
  outcomes check_db3c70e51283_16 e
example : tests check_db3c70e51283_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第二十三条（节选）　省住房城乡建设主管部门应当会同有关部门，制定电动汽车充电设施建设和运营维护地方标准、技术规范。
应为事项正反记录核对
-/
def check_db3c70e51283_23 : Rule :=
  ⟨"省住房城乡建设主管部门", .duty, "会同有关部门，制定电动汽车充电设施建设和运营维护地方标准、技术规范"⟩
theorem rule_db3c70e51283_23 (e : Evidence) :
    (review check_db3c70e51283_23 e = present check_db3c70e51283_23.mode ↔ eligible check_db3c70e51283_23 e ∧
      e.confirms check_db3c70e51283_23.conduct = .yes ∧ e.refutes check_db3c70e51283_23.conduct = .no) ∧
    (review check_db3c70e51283_23 e = absent check_db3c70e51283_23.mode ↔ eligible check_db3c70e51283_23 e ∧
      e.confirms check_db3c70e51283_23.conduct = .no ∧ e.refutes check_db3c70e51283_23.conduct = .yes) ∧
    (review check_db3c70e51283_23 e = .conflict ↔ eligible check_db3c70e51283_23 e ∧
      e.confirms check_db3c70e51283_23.conduct = .yes ∧ e.refutes check_db3c70e51283_23.conduct = .yes) :=
  outcomes check_db3c70e51283_23 e
example : tests check_db3c70e51283_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第七条（节选）　电子商务经营者从事经营活动，依法需要办理市场主体登记的，市场监督管理部门应当对符合登记条件的电子商务经营者核发电子营业执照。
应为事项正反记录核对
-/
def check_c1d8ab18291e_7 : Rule :=
  ⟨"电子商务经营者从事经营活动，依法需要办理市场主体登记的，市场监督管理部门", .duty, "对符合登记条件的电子商务经营者核发电子营业执照"⟩
theorem rule_c1d8ab18291e_7 (e : Evidence) :
    (review check_c1d8ab18291e_7 e = present check_c1d8ab18291e_7.mode ↔ eligible check_c1d8ab18291e_7 e ∧
      e.confirms check_c1d8ab18291e_7.conduct = .yes ∧ e.refutes check_c1d8ab18291e_7.conduct = .no) ∧
    (review check_c1d8ab18291e_7 e = absent check_c1d8ab18291e_7.mode ↔ eligible check_c1d8ab18291e_7 e ∧
      e.confirms check_c1d8ab18291e_7.conduct = .no ∧ e.refutes check_c1d8ab18291e_7.conduct = .yes) ∧
    (review check_c1d8ab18291e_7 e = .conflict ↔ eligible check_c1d8ab18291e_7 e ∧
      e.confirms check_c1d8ab18291e_7.conduct = .yes ∧ e.refutes check_c1d8ab18291e_7.conduct = .yes) :=
  outcomes check_c1d8ab18291e_7 e
example : tests check_c1d8ab18291e_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第九条（节选）　有关主管部门发现平台内经营者具有本条第一款规定情形的，应当要求电子商务平台经营者采取本条第一款规定的措施。
应为事项正反记录核对
-/
def check_c1d8ab18291e_9 : Rule :=
  ⟨"有关主管部门发现平台内经营者具有本条第一款规定情形的，", .duty, "要求电子商务平台经营者采取本条第一款规定的措施"⟩
theorem rule_c1d8ab18291e_9 (e : Evidence) :
    (review check_c1d8ab18291e_9 e = present check_c1d8ab18291e_9.mode ↔ eligible check_c1d8ab18291e_9 e ∧
      e.confirms check_c1d8ab18291e_9.conduct = .yes ∧ e.refutes check_c1d8ab18291e_9.conduct = .no) ∧
    (review check_c1d8ab18291e_9 e = absent check_c1d8ab18291e_9.mode ↔ eligible check_c1d8ab18291e_9 e ∧
      e.confirms check_c1d8ab18291e_9.conduct = .no ∧ e.refutes check_c1d8ab18291e_9.conduct = .yes) ∧
    (review check_c1d8ab18291e_9 e = .conflict ↔ eligible check_c1d8ab18291e_9 e ∧
      e.confirms check_c1d8ab18291e_9.conduct = .yes ∧ e.refutes check_c1d8ab18291e_9.conduct = .yes) :=
  outcomes check_c1d8ab18291e_9 e
example : tests check_c1d8ab18291e_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第十六条（节选）　提供网络餐饮服务的平台内经营者以及通过自建网站、其他网络服务提供网络餐饮服务的电子商务经营者，应当在经营者信息页面的显著位置以视频形式实时公开食品加工制作现场，并使用封签对配送的食品予以封口。
应为事项正反记录核对
-/
def check_c1d8ab18291e_16 : Rule :=
  ⟨"提供网络餐饮服务的平台内经营者以及通过自建网站、其他网络服务提供网络餐饮服务的电子商务经营者，", .duty, "在经营者信息页面的显著位置以视频形式实时公开食品加工制作现场，并使用封签对配送的食品予以封口"⟩
theorem rule_c1d8ab18291e_16 (e : Evidence) :
    (review check_c1d8ab18291e_16 e = present check_c1d8ab18291e_16.mode ↔ eligible check_c1d8ab18291e_16 e ∧
      e.confirms check_c1d8ab18291e_16.conduct = .yes ∧ e.refutes check_c1d8ab18291e_16.conduct = .no) ∧
    (review check_c1d8ab18291e_16 e = absent check_c1d8ab18291e_16.mode ↔ eligible check_c1d8ab18291e_16 e ∧
      e.confirms check_c1d8ab18291e_16.conduct = .no ∧ e.refutes check_c1d8ab18291e_16.conduct = .yes) ∧
    (review check_c1d8ab18291e_16 e = .conflict ↔ eligible check_c1d8ab18291e_16 e ∧
      e.confirms check_c1d8ab18291e_16.conduct = .yes ∧ e.refutes check_c1d8ab18291e_16.conduct = .yes) :=
  outcomes check_c1d8ab18291e_16 e
example : tests check_c1d8ab18291e_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第四十六条（节选）　任何组织或者个人有权对红十字领域的违法违规行为进行监督，向政府有关部门或者红十字会举报。
权利行使正反记录核对
-/
def check_2f95ac4c9517_46 : Rule :=
  ⟨"任何组织或者个人", .right, "对红十字领域的违法违规行为进行监督，向政府有关部门或者红十字会举报"⟩
theorem rule_2f95ac4c9517_46 (e : Evidence) :
    (review check_2f95ac4c9517_46 e = present check_2f95ac4c9517_46.mode ↔ eligible check_2f95ac4c9517_46 e ∧
      e.confirms check_2f95ac4c9517_46.conduct = .yes ∧ e.refutes check_2f95ac4c9517_46.conduct = .no) ∧
    (review check_2f95ac4c9517_46 e = absent check_2f95ac4c9517_46.mode ↔ eligible check_2f95ac4c9517_46 e ∧
      e.confirms check_2f95ac4c9517_46.conduct = .no ∧ e.refutes check_2f95ac4c9517_46.conduct = .yes) ∧
    (review check_2f95ac4c9517_46 e = .conflict ↔ eligible check_2f95ac4c9517_46 e ∧
      e.confirms check_2f95ac4c9517_46.conduct = .yes ∧ e.refutes check_2f95ac4c9517_46.conduct = .yes) :=
  outcomes check_2f95ac4c9517_46 e
example : tests check_2f95ac4c9517_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省统计工作监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f78cd41742b1
原文节选
第三条（节选）　统计工作必须坚持实事求是的原则，运用科学的方法，保障统计资料的准确性和及时性，为指导国民经济和社会发展提供服务。
应为事项正反记录核对
-/
def check_c35b945643f9_3 : Rule :=
  ⟨"统计工作", .duty, "坚持实事求是的原则，运用科学的方法，保障统计资料的准确性和及时性，为指导国民经济和社会发展提供服务"⟩
theorem rule_c35b945643f9_3 (e : Evidence) :
    (review check_c35b945643f9_3 e = present check_c35b945643f9_3.mode ↔ eligible check_c35b945643f9_3 e ∧
      e.confirms check_c35b945643f9_3.conduct = .yes ∧ e.refutes check_c35b945643f9_3.conduct = .no) ∧
    (review check_c35b945643f9_3 e = absent check_c35b945643f9_3.mode ↔ eligible check_c35b945643f9_3 e ∧
      e.confirms check_c35b945643f9_3.conduct = .no ∧ e.refutes check_c35b945643f9_3.conduct = .yes) ∧
    (review check_c35b945643f9_3 e = .conflict ↔ eligible check_c35b945643f9_3 e ∧
      e.confirms check_c35b945643f9_3.conduct = .yes ∧ e.refutes check_c35b945643f9_3.conduct = .yes) :=
  outcomes check_c35b945643f9_3 e
example : tests check_c35b945643f9_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第三条（节选）　机构编制、公务员管理、财政、人力资源社会保障、司法行政、大数据发展等部门，应当在各自职责范围内做好综合行政执法有关工作。
应为事项正反记录核对
-/
def check_b411474446e1_3 : Rule :=
  ⟨"机构编制、公务员管理、财政、人力资源社会保障、司法行政、大数据发展等部门，", .duty, "在各自职责范围内做好综合行政执法有关工作"⟩
theorem rule_b411474446e1_3 (e : Evidence) :
    (review check_b411474446e1_3 e = present check_b411474446e1_3.mode ↔ eligible check_b411474446e1_3 e ∧
      e.confirms check_b411474446e1_3.conduct = .yes ∧ e.refutes check_b411474446e1_3.conduct = .no) ∧
    (review check_b411474446e1_3 e = absent check_b411474446e1_3.mode ↔ eligible check_b411474446e1_3 e ∧
      e.confirms check_b411474446e1_3.conduct = .no ∧ e.refutes check_b411474446e1_3.conduct = .yes) ∧
    (review check_b411474446e1_3 e = .conflict ↔ eligible check_b411474446e1_3 e ∧
      e.confirms check_b411474446e1_3.conduct = .yes ∧ e.refutes check_b411474446e1_3.conduct = .yes) :=
  outcomes check_b411474446e1_3 e
example : tests check_b411474446e1_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第十条（节选）　本章第六条至第九条规定目录的制定机关，应当对目录实施情况定期组织评估，并根据执法依据变动、评估结果以及工作实际，对目录进行动态调整。
应为事项正反记录核对
-/
def check_b411474446e1_10 : Rule :=
  ⟨"本章第六条至第九条规定目录的制定机关，", .duty, "对目录实施情况定期组织评估，并根据执法依据变动、评估结果以及工作实际，对目录进行动态调整"⟩
theorem rule_b411474446e1_10 (e : Evidence) :
    (review check_b411474446e1_10 e = present check_b411474446e1_10.mode ↔ eligible check_b411474446e1_10 e ∧
      e.confirms check_b411474446e1_10.conduct = .yes ∧ e.refutes check_b411474446e1_10.conduct = .no) ∧
    (review check_b411474446e1_10 e = absent check_b411474446e1_10.mode ↔ eligible check_b411474446e1_10 e ∧
      e.confirms check_b411474446e1_10.conduct = .no ∧ e.refutes check_b411474446e1_10.conduct = .yes) ∧
    (review check_b411474446e1_10 e = .conflict ↔ eligible check_b411474446e1_10 e ∧
      e.confirms check_b411474446e1_10.conduct = .yes ∧ e.refutes check_b411474446e1_10.conduct = .yes) :=
  outcomes check_b411474446e1_10 e
example : tests check_b411474446e1_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第十八条（节选）　行政执法机关依法获取的证据材料，符合证据效力要求的，其他行政执法机关可以作为其行政执法证据使用。
可选事项正反记录核对
-/
def check_b411474446e1_18 : Rule :=
  ⟨"行政执法机关依法获取的证据材料，符合证据效力要求的，其他行政执法机关", .choice, "作为其行政执法证据使用"⟩
theorem rule_b411474446e1_18 (e : Evidence) :
    (review check_b411474446e1_18 e = present check_b411474446e1_18.mode ↔ eligible check_b411474446e1_18 e ∧
      e.confirms check_b411474446e1_18.conduct = .yes ∧ e.refutes check_b411474446e1_18.conduct = .no) ∧
    (review check_b411474446e1_18 e = absent check_b411474446e1_18.mode ↔ eligible check_b411474446e1_18 e ∧
      e.confirms check_b411474446e1_18.conduct = .no ∧ e.refutes check_b411474446e1_18.conduct = .yes) ∧
    (review check_b411474446e1_18 e = .conflict ↔ eligible check_b411474446e1_18 e ∧
      e.confirms check_b411474446e1_18.conduct = .yes ∧ e.refutes check_b411474446e1_18.conduct = .yes) :=
  outcomes check_b411474446e1_18 e
example : tests check_b411474446e1_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第二十一条（节选）　行政执法机关应当根据抽查对象的信用等级、风险程度,相应增减随机抽查的比例频次和概率,对有不良信用记录、风险高的加大抽查力度,对信用较好、风险较低的适当减少抽查。
应为事项正反记录核对
-/
def check_b411474446e1_21 : Rule :=
  ⟨"行政执法机关", .duty, "根据抽查对象的信用等级、风险程度,相应增减随机抽查的比例频次和概率,对有不良信用记录、风险高的加大抽查力度,对信用较好、风险较低的适当减少抽查"⟩
theorem rule_b411474446e1_21 (e : Evidence) :
    (review check_b411474446e1_21 e = present check_b411474446e1_21.mode ↔ eligible check_b411474446e1_21 e ∧
      e.confirms check_b411474446e1_21.conduct = .yes ∧ e.refutes check_b411474446e1_21.conduct = .no) ∧
    (review check_b411474446e1_21 e = absent check_b411474446e1_21.mode ↔ eligible check_b411474446e1_21 e ∧
      e.confirms check_b411474446e1_21.conduct = .no ∧ e.refutes check_b411474446e1_21.conduct = .yes) ∧
    (review check_b411474446e1_21 e = .conflict ↔ eligible check_b411474446e1_21 e ∧
      e.confirms check_b411474446e1_21.conduct = .yes ∧ e.refutes check_b411474446e1_21.conduct = .yes) :=
  outcomes check_b411474446e1_21 e
example : tests check_b411474446e1_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第六条（节选）　省城乡建设主管部门应当依据国家标准，结合本省自然环境条件和经济发展水平，制定绿色建筑强制性标准，确定相应等级绿色建筑的技术要求。
应为事项正反记录核对
-/
def check_1084ab218d70_6 : Rule :=
  ⟨"省城乡建设主管部门", .duty, "依据国家标准，结合本省自然环境条件和经济发展水平，制定绿色建筑强制性标准，确定相应等级绿色建筑的技术要求"⟩
theorem rule_1084ab218d70_6 (e : Evidence) :
    (review check_1084ab218d70_6 e = present check_1084ab218d70_6.mode ↔ eligible check_1084ab218d70_6 e ∧
      e.confirms check_1084ab218d70_6.conduct = .yes ∧ e.refutes check_1084ab218d70_6.conduct = .no) ∧
    (review check_1084ab218d70_6 e = absent check_1084ab218d70_6.mode ↔ eligible check_1084ab218d70_6 e ∧
      e.confirms check_1084ab218d70_6.conduct = .no ∧ e.refutes check_1084ab218d70_6.conduct = .yes) ∧
    (review check_1084ab218d70_6 e = .conflict ↔ eligible check_1084ab218d70_6 e ∧
      e.confirms check_1084ab218d70_6.conduct = .yes ∧ e.refutes check_1084ab218d70_6.conduct = .yes) :=
  outcomes check_1084ab218d70_6 e
example : tests check_1084ab218d70_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第二十七条（节选）　民用建筑的建设应当推广应用自然通风、自然采光、雨水利用、余热利用、白蚁生态防治和太阳能、浅层地热能、空气能利用等先进、适用技术。
应为事项正反记录核对
-/
def check_1084ab218d70_27 : Rule :=
  ⟨"民用建筑的建设", .duty, "推广应用自然通风、自然采光、雨水利用、余热利用、白蚁生态防治和太阳能、浅层地热能、空气能利用等先进、适用技术"⟩
theorem rule_1084ab218d70_27 (e : Evidence) :
    (review check_1084ab218d70_27 e = present check_1084ab218d70_27.mode ↔ eligible check_1084ab218d70_27 e ∧
      e.confirms check_1084ab218d70_27.conduct = .yes ∧ e.refutes check_1084ab218d70_27.conduct = .no) ∧
    (review check_1084ab218d70_27 e = absent check_1084ab218d70_27.mode ↔ eligible check_1084ab218d70_27 e ∧
      e.confirms check_1084ab218d70_27.conduct = .no ∧ e.refutes check_1084ab218d70_27.conduct = .yes) ∧
    (review check_1084ab218d70_27 e = .conflict ↔ eligible check_1084ab218d70_27 e ∧
      e.confirms check_1084ab218d70_27.conduct = .yes ∧ e.refutes check_1084ab218d70_27.conduct = .yes) :=
  outcomes check_1084ab218d70_27 e
example : tests check_1084ab218d70_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第三十一条（节选）　可再生能源利用设施应当与建筑主体一体化设计，同步施工、同步验收。
应为事项正反记录核对
-/
def check_1084ab218d70_31 : Rule :=
  ⟨"可再生能源利用设施", .duty, "与建筑主体一体化设计，同步施工、同步验收"⟩
theorem rule_1084ab218d70_31 (e : Evidence) :
    (review check_1084ab218d70_31 e = present check_1084ab218d70_31.mode ↔ eligible check_1084ab218d70_31 e ∧
      e.confirms check_1084ab218d70_31.conduct = .yes ∧ e.refutes check_1084ab218d70_31.conduct = .no) ∧
    (review check_1084ab218d70_31 e = absent check_1084ab218d70_31.mode ↔ eligible check_1084ab218d70_31 e ∧
      e.confirms check_1084ab218d70_31.conduct = .no ∧ e.refutes check_1084ab218d70_31.conduct = .yes) ∧
    (review check_1084ab218d70_31 e = .conflict ↔ eligible check_1084ab218d70_31 e ∧
      e.confirms check_1084ab218d70_31.conduct = .yes ∧ e.refutes check_1084ab218d70_31.conduct = .yes) :=
  outcomes check_1084ab218d70_31 e
example : tests check_1084ab218d70_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第二十条（节选）　基本养老保险基金存入银行或者购买国债的，在确保职工基本养老金等发放的同时，应当选择合理的存款期限或者国债期限，提高基金的利息收益。
应为事项正反记录核对
-/
def check_e81b1a594a42_20 : Rule :=
  ⟨"基本养老保险基金存入银行或者购买国债的，在确保职工基本养老金等发放的同时，", .duty, "选择合理的存款期限或者国债期限，提高基金的利息收益"⟩
theorem rule_e81b1a594a42_20 (e : Evidence) :
    (review check_e81b1a594a42_20 e = present check_e81b1a594a42_20.mode ↔ eligible check_e81b1a594a42_20 e ∧
      e.confirms check_e81b1a594a42_20.conduct = .yes ∧ e.refutes check_e81b1a594a42_20.conduct = .no) ∧
    (review check_e81b1a594a42_20 e = absent check_e81b1a594a42_20.mode ↔ eligible check_e81b1a594a42_20 e ∧
      e.confirms check_e81b1a594a42_20.conduct = .no ∧ e.refutes check_e81b1a594a42_20.conduct = .yes) ∧
    (review check_e81b1a594a42_20 e = .conflict ↔ eligible check_e81b1a594a42_20 e ∧
      e.confirms check_e81b1a594a42_20.conduct = .yes ∧ e.refutes check_e81b1a594a42_20.conduct = .yes) :=
  outcomes check_e81b1a594a42_20 e
example : tests check_e81b1a594a42_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第六十三条（节选）　交通运输主管部门应当严格按照法定权限和程序进行监督检查。
应为事项正反记录核对
-/
def check_d5b278273081_63 : Rule :=
  ⟨"交通运输主管部门", .duty, "严格按照法定权限和程序进行监督检查"⟩
theorem rule_d5b278273081_63 (e : Evidence) :
    (review check_d5b278273081_63 e = present check_d5b278273081_63.mode ↔ eligible check_d5b278273081_63 e ∧
      e.confirms check_d5b278273081_63.conduct = .yes ∧ e.refutes check_d5b278273081_63.conduct = .no) ∧
    (review check_d5b278273081_63 e = absent check_d5b278273081_63.mode ↔ eligible check_d5b278273081_63 e ∧
      e.confirms check_d5b278273081_63.conduct = .no ∧ e.refutes check_d5b278273081_63.conduct = .yes) ∧
    (review check_d5b278273081_63 e = .conflict ↔ eligible check_d5b278273081_63 e ∧
      e.confirms check_d5b278273081_63.conduct = .yes ∧ e.refutes check_d5b278273081_63.conduct = .yes) :=
  outcomes check_d5b278273081_63 e
example : tests check_d5b278273081_63 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第二十七条（节选）　省人民政府建设主管部门核发选址意见书前，应当征求建设项目所在地的城市、县人民政府城乡规划主管部门意见。
应为事项正反记录核对
-/
def check_5e3d94522811_27 : Rule :=
  ⟨"省人民政府建设主管部门核发选址意见书前，", .duty, "征求建设项目所在地的城市、县人民政府城乡规划主管部门意见"⟩
theorem rule_5e3d94522811_27 (e : Evidence) :
    (review check_5e3d94522811_27 e = present check_5e3d94522811_27.mode ↔ eligible check_5e3d94522811_27 e ∧
      e.confirms check_5e3d94522811_27.conduct = .yes ∧ e.refutes check_5e3d94522811_27.conduct = .no) ∧
    (review check_5e3d94522811_27 e = absent check_5e3d94522811_27.mode ↔ eligible check_5e3d94522811_27 e ∧
      e.confirms check_5e3d94522811_27.conduct = .no ∧ e.refutes check_5e3d94522811_27.conduct = .yes) ∧
    (review check_5e3d94522811_27 e = .conflict ↔ eligible check_5e3d94522811_27 e ∧
      e.confirms check_5e3d94522811_27.conduct = .yes ∧ e.refutes check_5e3d94522811_27.conduct = .yes) :=
  outcomes check_5e3d94522811_27 e
example : tests check_5e3d94522811_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第七条（节选）　省农业农村、林业、粮食等部门应当依托一体化智能化公共数据平台，将本部门的食品安全管理系统与省食品安全追溯系统对接或者整合，实现追溯信息的互通互享。
应为事项正反记录核对
-/
def check_d3d79a263e8a_7 : Rule :=
  ⟨"省农业农村、林业、粮食等部门", .duty, "依托一体化智能化公共数据平台，将本部门的食品安全管理系统与省食品安全追溯系统对接或者整合，实现追溯信息的互通互享"⟩
theorem rule_d3d79a263e8a_7 (e : Evidence) :
    (review check_d3d79a263e8a_7 e = present check_d3d79a263e8a_7.mode ↔ eligible check_d3d79a263e8a_7 e ∧
      e.confirms check_d3d79a263e8a_7.conduct = .yes ∧ e.refutes check_d3d79a263e8a_7.conduct = .no) ∧
    (review check_d3d79a263e8a_7 e = absent check_d3d79a263e8a_7.mode ↔ eligible check_d3d79a263e8a_7 e ∧
      e.confirms check_d3d79a263e8a_7.conduct = .no ∧ e.refutes check_d3d79a263e8a_7.conduct = .yes) ∧
    (review check_d3d79a263e8a_7 e = .conflict ↔ eligible check_d3d79a263e8a_7 e ∧
      e.confirms check_d3d79a263e8a_7.conduct = .yes ∧ e.refutes check_d3d79a263e8a_7.conduct = .yes) :=
  outcomes check_d3d79a263e8a_7 e
example : tests check_d3d79a263e8a_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第七条（节选）　示范区建设应当注重激发全社会促进共同富裕的积极性、主动性和创造性，支持人民团体、社会组织、企业事业单位、个人等社会各方面积极参与，各尽所能、各尽其才、各得其所，通过共同奋斗实现共建共享。
应为事项正反记录核对
-/
def check_968e59c30dc9_7 : Rule :=
  ⟨"示范区建设", .duty, "注重激发全社会促进共同富裕的积极性、主动性和创造性，支持人民团体、社会组织、企业事业单位、个人等社会各方面积极参与，各尽所能、各尽其才、各得其所，通过共同奋斗实现共建共享"⟩
theorem rule_968e59c30dc9_7 (e : Evidence) :
    (review check_968e59c30dc9_7 e = present check_968e59c30dc9_7.mode ↔ eligible check_968e59c30dc9_7 e ∧
      e.confirms check_968e59c30dc9_7.conduct = .yes ∧ e.refutes check_968e59c30dc9_7.conduct = .no) ∧
    (review check_968e59c30dc9_7 e = absent check_968e59c30dc9_7.mode ↔ eligible check_968e59c30dc9_7 e ∧
      e.confirms check_968e59c30dc9_7.conduct = .no ∧ e.refutes check_968e59c30dc9_7.conduct = .yes) ∧
    (review check_968e59c30dc9_7 e = .conflict ↔ eligible check_968e59c30dc9_7 e ∧
      e.confirms check_968e59c30dc9_7.conduct = .yes ∧ e.refutes check_968e59c30dc9_7.conduct = .yes) :=
  outcomes check_968e59c30dc9_7 e
example : tests check_968e59c30dc9_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
