import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第六条（节选）　本规定第四条第四项、第五项、第十四项、第十五项、第十六项、第十七项和第五条第二项、第三项、第五项、第六项规定的重大事项的讨论、决定，按照有关法律、法规规定执行。
明列依据与办理记录核对
-/
def check_a7862a613140_6 : Rule :=
  ⟨"本规定第四条第四项、第五项、第十四项、第十五项、第十六项、第十七项和第五条第二项、第三项、第五项、第六项规定的重大事项的讨论、决定，", .record, .rule, "按照有关法律、法规规定", "执行"⟩
theorem rule_a7862a613140_6 (e : Evidence) :
    review check_a7862a613140_6 e = .matched ↔ confirmed check_a7862a613140_6 e :=
  matched_iff check_a7862a613140_6 e
example : tests check_a7862a613140_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第七条（节选）　办理残疾人证免收工本费和残疾评定费，所需经费按照有关规定纳入市级预算保障。
明列依据与办理记录核对
-/
def check_1f90cda263ef_7 : Rule :=
  ⟨"办理残疾人证免收工本费和残疾评定费，所需经费", .record, .rule, "按照有关规定", "纳入市级预算保障"⟩
theorem rule_1f90cda263ef_7 (e : Evidence) :
    review check_1f90cda263ef_7 e = .matched ↔ confirmed check_1f90cda263ef_7 e :=
  matched_iff check_1f90cda263ef_7 e
example : tests check_1f90cda263ef_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第七十二条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以根据工作需要，对立法建议、地方性法规草案或者地方性法规组织立法前、立法中和立法后评估。
明列依据与可选行为核对
-/
def check_c6e29f0666d5_72 : Rule :=
  ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .option, .need, "根据工作需要", "对立法建议、地方性法规草案或者地方性法规组织立法前、立法中和立法后评估"⟩
theorem rule_c6e29f0666d5_72 (e : Evidence) :
    review check_c6e29f0666d5_72 e = .matched ↔ confirmed check_c6e29f0666d5_72 e :=
  matched_iff check_c6e29f0666d5_72 e
example : tests check_c6e29f0666d5_72 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第二十九条（节选）　市、县人民政府根据发展需要，依法组织编制近期建设规划，
实际情况和需要核对
-/
def check_e171b07aa5df_29 : Rule :=
  ⟨"市、县人民政府", .record, .need, "根据发展需要", "依法组织编制近期建设规划"⟩
theorem rule_e171b07aa5df_29 (e : Evidence) :
    review check_e171b07aa5df_29 e = .matched ↔ confirmed check_e171b07aa5df_29 e :=
  matched_iff check_e171b07aa5df_29 e
example : tests check_e171b07aa5df_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第二十六条（节选）　山体修复治理工程竣工后，国土资源主管部门依照法律法规和国家标准组织或者参加竣工验收。
明列依据与办理记录核对
-/
def check_f1add642c296_26 : Rule :=
  ⟨"山体修复治理工程竣工后，国土资源主管部门", .record, .standard, "依照法律法规和国家标准", "组织或者参加竣工验收"⟩
theorem rule_f1add642c296_26 (e : Evidence) :
    review check_f1add642c296_26 e = .matched ↔ confirmed check_f1add642c296_26 e :=
  matched_iff check_f1add642c296_26 e
example : tests check_f1add642c296_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第十四条（节选）　综合档案馆可以根据需要，对散存在社会上的反映社会政治、经济、科学、文化等活动及著名人士、名胜古迹、风土民情、地理地貌和历史上的重大事件及有保存价值的史志、圣旨、家（族）谱等不同载体的档案史料进行征集。
明列依据与可选行为核对
-/
def check_ccc88742b8a6_14 : Rule :=
  ⟨"综合档案馆", .option, .need, "根据需要", "对散存在社会上的反映社会政治、经济、科学、文化等活动及著名人士、名胜古迹、风土民情、地理地貌和历史上的重大事件及有保存价值的史志、圣旨、家（族）谱等不同载体的档案史料进行征集"⟩
theorem rule_ccc88742b8a6_14 (e : Evidence) :
    review check_ccc88742b8a6_14 e = .matched ↔ confirmed check_ccc88742b8a6_14 e :=
  matched_iff check_ccc88742b8a6_14 e
example : tests check_ccc88742b8a6_14 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第二十一条（节选）　落实河湖定期普查制度，按照规定实行河湖名录管理，
明列依据与办理记录核对
-/
def check_6699a2a37f4b_21 : Rule :=
  ⟨"落实河湖定期普查制度，", .record, .rule, "按照规定", "实行河湖名录管理"⟩
theorem rule_6699a2a37f4b_21 (e : Evidence) :
    review check_6699a2a37f4b_21 e = .matched ↔ confirmed check_6699a2a37f4b_21 e :=
  matched_iff check_6699a2a37f4b_21 e
example : tests check_6699a2a37f4b_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第十二条（节选）　各类档案的保管期限，按照市档案行政管理部门制订的济南市行政村档案保管期限的规定执行。
明列依据与办理记录核对
-/
def check_3e43724c290b_12 : Rule :=
  ⟨"各类档案的保管期限，", .record, .rule, "按照市档案行政管理部门制订的济南市行政村档案保管期限的规定", "执行"⟩
theorem rule_3e43724c290b_12 (e : Evidence) :
    review check_3e43724c290b_12 e = .matched ↔ confirmed check_3e43724c290b_12 e :=
  matched_iff check_3e43724c290b_12 e
example : tests check_3e43724c290b_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第五条（节选）　黄河流域管理机构、发展改革、工业和信息化、财政、自然资源和规划、生态环境、住房和城乡建设、农业农村、园林和林业绿化、行政审批服务等部门依据各自职责，配合做好水资源节约集约利用相关工作。
明列依据与办理记录核对
-/
def check_52433873a7c3_5 : Rule :=
  ⟨"黄河流域管理机构、发展改革、工业和信息化、财政、自然资源和规划、生态环境、住房和城乡建设、农业农村、园林和林业绿化、行政审批服务等部门", .record, .division, "依据各自职责", "配合做好水资源节约集约利用相关工作"⟩
theorem rule_52433873a7c3_5 (e : Evidence) :
    review check_52433873a7c3_5 e = .matched ↔ confirmed check_52433873a7c3_5 e :=
  matched_iff check_52433873a7c3_5 e
example : tests check_52433873a7c3_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
