import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第五十三条（节选）　补选代表的程序和方式，按照《山西省各级人民代表大会选举实施细则》有关规定办理。
明列依据与办理记录核对
-/
def check_adb3eff7335a_53 : Rule :=
  ⟨"补选代表的程序和方式，", .record, .rule, "按照《山西省各级人民代表大会选举实施细则》有关规定", "办理"⟩
theorem rule_adb3eff7335a_53 (e : Evidence) :
    review check_adb3eff7335a_53 e = .matched ↔ confirmed check_adb3eff7335a_53 e :=
  matched_iff check_adb3eff7335a_53 e
example : tests check_adb3eff7335a_53 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第七条（节选）　2.按照职责分工办理和督办代表建议、批评和意见；
明列依据与办理记录核对
-/
def check_3cdd77cc9c63_7 : Rule :=
  ⟨"2.", .record, .division, "按照职责分工", "办理和督办代表建议、批评和意见"⟩
theorem rule_3cdd77cc9c63_7 (e : Evidence) :
    review check_3cdd77cc9c63_7 e = .matched ↔ confirmed check_3cdd77cc9c63_7 e :=
  matched_iff check_3cdd77cc9c63_7 e
example : tests check_3cdd77cc9c63_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，依照法定职权和法定程序举行会议、开展工作。
明列依据与办理记录核对
-/
def check_b7c33371cae0_2 : Rule :=
  ⟨"常务委员会坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议、开展工作"⟩
theorem rule_b7c33371cae0_2 (e : Evidence) :
    review check_b7c33371cae0_2 e = .matched ↔ confirmed check_b7c33371cae0_2 e :=
  matched_iff check_b7c33371cae0_2 e
example : tests check_b7c33371cae0_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第三十条（节选）　地方性法规案、报请批准的地方性法规的提出和审议，依照《山西省地方立法条例》的有关规定执行。
明列依据与办理记录核对
-/
def check_b7c33371cae0_30 : Rule :=
  ⟨"地方性法规案、报请批准的地方性法规的提出和审议，", .record, .rule, "依照《山西省地方立法条例》的有关规定", "执行"⟩
theorem rule_b7c33371cae0_30 (e : Evidence) :
    review check_b7c33371cae0_30 e = .matched ↔ confirmed check_b7c33371cae0_30 e :=
  matched_iff check_b7c33371cae0_30 e
example : tests check_b7c33371cae0_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第三十一条（节选）　人事任免案的提出和审议，依照《山西省人民代表大会常务委员会人事任免办法》的有关规定执行。
明列依据与办理记录核对
-/
def check_b7c33371cae0_31 : Rule :=
  ⟨"人事任免案的提出和审议，", .record, .rule, "依照《山西省人民代表大会常务委员会人事任免办法》的有关规定", "执行"⟩
theorem rule_b7c33371cae0_31 (e : Evidence) :
    review check_b7c33371cae0_31 e = .matched ↔ confirmed check_b7c33371cae0_31 e :=
  matched_iff check_b7c33371cae0_31 e
example : tests check_b7c33371cae0_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第七条（节选）　企业依照有关规定享受有关生产经营活动的优惠政策。
明列依据与办理记录核对
-/
def check_375bd5577111_7 : Rule :=
  ⟨"企业", .record, .rule, "依照有关规定", "享受有关生产经营活动的优惠政策"⟩
theorem rule_375bd5577111_7 (e : Evidence) :
    review check_375bd5577111_7 e = .matched ↔ confirmed check_375bd5577111_7 e :=
  matched_iff check_375bd5577111_7 e
example : tests check_375bd5577111_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第五条（节选）　县级以上人民政府科学技术行政部门和其他有关部门按照各自职责，具体负责管理、指导和协调本行政区域内的科技成果转化工作。
明列依据与办理记录核对
-/
def check_fdba6997c789_5 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门和其他有关部门", .record, .division, "按照各自职责", "具体负责管理、指导和协调本行政区域内的科技成果转化工作"⟩
theorem rule_fdba6997c789_5 (e : Evidence) :
    review check_fdba6997c789_5 e = .matched ↔ confirmed check_fdba6997c789_5 e :=
  matched_iff check_fdba6997c789_5 e
example : tests check_fdba6997c789_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第十四条（节选）　设区的市人民政府根据产业和区域发展需要，建立完善技术交易市场，
实际情况和需要核对
-/
def check_fdba6997c789_14 : Rule :=
  ⟨"设区的市人民政府", .record, .need, "根据产业和区域发展需要", "建立完善技术交易市场"⟩
theorem rule_fdba6997c789_14 (e : Evidence) :
    review check_fdba6997c789_14 e = .matched ↔ confirmed check_fdba6997c789_14 e :=
  matched_iff check_fdba6997c789_14 e
example : tests check_fdba6997c789_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第四十二条（节选）　具体折算按国家行业标准执行。
明列依据与办理记录核对
-/
def check_a060a236c9e1_42 : Rule :=
  ⟨"具体折算", .record, .standard, "按国家行业标准", "执行"⟩
theorem rule_a060a236c9e1_42 (e : Evidence) :
    review check_a060a236c9e1_42 e = .matched ↔ confirmed check_a060a236c9e1_42 e :=
  matched_iff check_a060a236c9e1_42 e
example : tests check_a060a236c9e1_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第二十三条（节选）　按照选举法的规定，对年满十八周岁有选举权和被选举权的中华人民共和国公民，
明列依据与办理记录核对
-/
def check_4d4f4eb0ccae_23 : Rule :=
  ⟨"", .record, .rule, "按照选举法的规定", "对年满十八周岁有选举权和被选举权的中华人民共和国公民"⟩
theorem rule_4d4f4eb0ccae_23 (e : Evidence) :
    review check_4d4f4eb0ccae_23 e = .matched ↔ confirmed check_4d4f4eb0ccae_23 e :=
  matched_iff check_4d4f4eb0ccae_23 e
example : tests check_4d4f4eb0ccae_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第七条（节选）　县（市、区）人民政府根据土地整治规划，组织编制本行政区域的土地整治年度计划。
明列依据与办理记录核对
-/
def check_eda67111f45a_7 : Rule :=
  ⟨"县（市、区）人民政府", .record, .plan, "根据土地整治规划", "组织编制本行政区域的土地整治年度计划"⟩
theorem rule_eda67111f45a_7 (e : Evidence) :
    review check_eda67111f45a_7 e = .matched ↔ confirmed check_eda67111f45a_7 e :=
  matched_iff check_eda67111f45a_7 e
example : tests check_eda67111f45a_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第二十二条（节选）　城乡居民补充养老保险与基本养老保险、优抚安置、城乡居民最低生活保障、农村五保供养等社会保障制度以及农村部分计划生育家庭奖励扶助制度的衔接，按照有关规定执行。
明列依据与办理记录核对
-/
def check_215eb8c8f34a_22 : Rule :=
  ⟨"城乡居民补充养老保险与基本养老保险、优抚安置、城乡居民最低生活保障、农村五保供养等社会保障制度以及农村部分计划生育家庭奖励扶助制度的衔接，", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_215eb8c8f34a_22 (e : Evidence) :
    review check_215eb8c8f34a_22 e = .matched ↔ confirmed check_215eb8c8f34a_22 e :=
  matched_iff check_215eb8c8f34a_22 e
example : tests check_215eb8c8f34a_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第二十九条（节选）　房地产开发企业销售已经抵押的商品房时，按照《中华人民共和国担保法》的有关规定执行。
明列依据与办理记录核对
-/
def check_f9c337ff9d6b_29 : Rule :=
  ⟨"房地产开发企业销售已经抵押的商品房时，", .record, .rule, "按照《中华人民共和国担保法》的有关规定", "执行"⟩
theorem rule_f9c337ff9d6b_29 (e : Evidence) :
    review check_f9c337ff9d6b_29 e = .matched ↔ confirmed check_f9c337ff9d6b_29 e :=
  matched_iff check_f9c337ff9d6b_29 e
example : tests check_f9c337ff9d6b_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第三十二条（节选）　符合条件的城市更新项目，按照有关规定享受行政事业性收费减免、政府性基金减免，
明列依据与办理记录核对
-/
def check_4f5332f62436_32 : Rule :=
  ⟨"符合条件的城市更新项目，", .record, .rule, "按照有关规定", "享受行政事业性收费减免、政府性基金减免"⟩
theorem rule_4f5332f62436_32 (e : Evidence) :
    review check_4f5332f62436_32 e = .matched ↔ confirmed check_4f5332f62436_32 e :=
  matched_iff check_4f5332f62436_32 e
example : tests check_4f5332f62436_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第三条（节选）　人民代表大会专门委员会、常务委员会工作机构和办事机构按照职责分工，承担常务委员会行使监督职权的具体工作。
明列依据与办理记录核对
-/
def check_3b4db355cb08_3 : Rule :=
  ⟨"人民代表大会专门委员会、常务委员会工作机构和办事机构", .record, .division, "按照职责分工", "承担常务委员会行使监督职权的具体工作"⟩
theorem rule_3b4db355cb08_3 (e : Evidence) :
    review check_3b4db355cb08_3 e = .matched ↔ confirmed check_3b4db355cb08_3 e :=
  matched_iff check_3b4db355cb08_3 e
example : tests check_3b4db355cb08_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第五条（节选）　常务委员会办公厅（室）根据建议拟定年度监督工作计划，征求常务委员会组成人员意见，
明列依据与办理记录核对
-/
def check_3b4db355cb08_5 : Rule :=
  ⟨"常务委员会办公厅（室）", .record, .plan, "根据建议拟定年度监督工作计划", "征求常务委员会组成人员意见"⟩
theorem rule_3b4db355cb08_5 (e : Evidence) :
    review check_3b4db355cb08_5 e = .matched ↔ confirmed check_3b4db355cb08_5 e :=
  matched_iff check_3b4db355cb08_5 e
example : tests check_3b4db355cb08_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第三十六条（节选）　质询、特定问题的调查及撤职案的审议和决定的具体程序，按照监督法等法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_3b4db355cb08_36 : Rule :=
  ⟨"质询、特定问题的调查及撤职案的审议和决定的具体程序，", .record, .rule, "按照监督法等法律、法规的规定", "执行"⟩
theorem rule_3b4db355cb08_36 (e : Evidence) :
    review check_3b4db355cb08_36 e = .matched ↔ confirmed check_3b4db355cb08_36 e :=
  matched_iff check_3b4db355cb08_36 e
example : tests check_3b4db355cb08_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第二十四条（节选）　本省行政区域内确需使用方言或者保留、使用繁体字、异体字的，按照《中华人民共和国国家通用语言文字法》的有关规定执行。
明列依据与办理记录核对
-/
def check_9d43749ef6bb_24 : Rule :=
  ⟨"本省行政区域内确需使用方言或者保留、使用繁体字、异体字的，", .record, .rule, "按照《中华人民共和国国家通用语言文字法》的有关规定", "执行"⟩
theorem rule_9d43749ef6bb_24 (e : Evidence) :
    review check_9d43749ef6bb_24 e = .matched ↔ confirmed check_9d43749ef6bb_24 e :=
  matched_iff check_9d43749ef6bb_24 e
example : tests check_9d43749ef6bb_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第三十七条（节选）　村民委员会成员的选举、罢免、辞职和补选，按照.山西省村民委员会选举办法.的有关规定执行。
明列依据与办理记录核对
-/
def check_496b186005d9_37 : Rule :=
  ⟨"村民委员会成员的选举、罢免、辞职和补选，", .record, .rule, "按照.山西省村民委员会选举办法.的有关规定", "执行"⟩
theorem rule_496b186005d9_37 (e : Evidence) :
    review check_496b186005d9_37 e = .matched ↔ confirmed check_496b186005d9_37 e :=
  matched_iff check_496b186005d9_37 e
example : tests check_496b186005d9_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第二十三条（节选）　对因正当理由转学、退学的学生，民办学校应当按照省人民政府教育行政部门、劳动和社会保障行政部门的规定，退还其有关费用。
明列依据与办理记录核对
-/
def check_047247a013ef_23 : Rule :=
  ⟨"对因正当理由转学、退学的学生，民办学校", .duty, .rule, "按照省人民政府教育行政部门、劳动和社会保障行政部门的规定", "退还其有关费用"⟩
theorem rule_047247a013ef_23 (e : Evidence) :
    review check_047247a013ef_23 e = .matched ↔ confirmed check_047247a013ef_23 e :=
  matched_iff check_047247a013ef_23 e
example : tests check_047247a013ef_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第七条（节选）　省人民政府根据经济社会发展、产业结构、就业需求、人口变化等实际情况，推动职业学校整合优化，
实际情况和需要核对
-/
def check_aece02b685da_7 : Rule :=
  ⟨"省人民政府", .record, .circumstance, "根据经济社会发展、产业结构、就业需求、人口变化等实际情况", "推动职业学校整合优化"⟩
theorem rule_aece02b685da_7 (e : Evidence) :
    review check_aece02b685da_7 e = .matched ↔ confirmed check_aece02b685da_7 e :=
  matched_iff check_aece02b685da_7 e
example : tests check_aece02b685da_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第三十一条（节选）　县级以上人民政府发展改革、财政等部门按照有关规定，对产教融合型企业提供资金支持。
明列依据与办理记录核对
-/
def check_aece02b685da_31 : Rule :=
  ⟨"县级以上人民政府发展改革、财政等部门", .record, .rule, "按照有关规定", "对产教融合型企业提供资金支持"⟩
theorem rule_aece02b685da_31 (e : Evidence) :
    review check_aece02b685da_31 e = .matched ↔ confirmed check_aece02b685da_31 e :=
  matched_iff check_aece02b685da_31 e
example : tests check_aece02b685da_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第五十五条（节选）　机动车发生交通事故造成人身伤亡、财产损失的，依照《中华人民共和国道路交通安全法》第七十六条的规定办理。
明列依据与办理记录核对
-/
def check_4729a5747ba5_55 : Rule :=
  ⟨"机动车发生交通事故造成人身伤亡、财产损失的，", .record, .rule, "依照《中华人民共和国道路交通安全法》第七十六条的规定", "办理"⟩
theorem rule_4729a5747ba5_55 (e : Evidence) :
    review check_4729a5747ba5_55 e = .matched ↔ confirmed check_4729a5747ba5_55 e :=
  matched_iff check_4729a5747ba5_55 e
example : tests check_4729a5747ba5_55 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文节选
第十一条（节选）　县级以上人民政府应当根据当地创业工作实际，规划、建设创业经营场所，
实际情况和需要核对
-/
def check_6a0607183667_11 : Rule :=
  ⟨"县级以上人民政府", .duty, .circumstance, "根据当地创业工作实际", "规划、建设创业经营场所"⟩
theorem rule_6a0607183667_11 (e : Evidence) :
    review check_6a0607183667_11 e = .matched ↔ confirmed check_6a0607183667_11 e :=
  matched_iff check_6a0607183667_11 e
example : tests check_6a0607183667_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第二十九条（节选）　发生技术合同纠纷时，按照《中华人民共和国合同法》第一百二十八条的规定办理。
明列依据与办理记录核对
-/
def check_6dd7ebcc7278_29 : Rule :=
  ⟨"发生技术合同纠纷时，", .record, .rule, "按照《中华人民共和国合同法》第一百二十八条的规定", "办理"⟩
theorem rule_6dd7ebcc7278_29 (e : Evidence) :
    review check_6dd7ebcc7278_29 e = .matched ↔ confirmed check_6dd7ebcc7278_29 e :=
  matched_iff check_6dd7ebcc7278_29 e
example : tests check_6dd7ebcc7278_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第二十八条（节选）　就业困难残疾人实现灵活就业的，按规定给予社会保险补贴。
明列依据与办理记录核对
-/
def check_1f7b732711b3_28 : Rule :=
  ⟨"就业困难残疾人实现灵活就业的，", .record, .rule, "按规定", "给予社会保险补贴"⟩
theorem rule_1f7b732711b3_28 (e : Evidence) :
    review check_1f7b732711b3_28 e = .matched ↔ confirmed check_1f7b732711b3_28 e :=
  matched_iff check_1f7b732711b3_28 e
example : tests check_1f7b732711b3_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第十条（节选）　省人民政府根据农村人居环境质量改善需要，制定农村生活污水处理设施水污染物排放地方标准。
实际情况和需要核对
-/
def check_13905b1b4cad_10 : Rule :=
  ⟨"省人民政府", .record, .need, "根据农村人居环境质量改善需要", "制定农村生活污水处理设施水污染物排放地方标准"⟩
theorem rule_13905b1b4cad_10 (e : Evidence) :
    review check_13905b1b4cad_10 e = .matched ↔ confirmed check_13905b1b4cad_10 e :=
  matched_iff check_13905b1b4cad_10 e
example : tests check_13905b1b4cad_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第十三条（节选）　设区的市、县级人民政府和省直属国有林管理机构，按照国家级公益林和省级公益林区划界定的技术规定，提出永久性生态公益林划定意见，
明列依据与办理记录核对
-/
def check_52ff6c746df4_13 : Rule :=
  ⟨"设区的市、县级人民政府和省直属国有林管理机构，", .record, .rule, "按照国家级公益林和省级公益林区划界定的技术规定", "提出永久性生态公益林划定意见"⟩
theorem rule_52ff6c746df4_13 (e : Evidence) :
    review check_52ff6c746df4_13 e = .matched ↔ confirmed check_52ff6c746df4_13 e :=
  matched_iff check_52ff6c746df4_13 e
example : tests check_52ff6c746df4_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第十八条（节选）　公共信用信息的公示、保存期限，依照法律、行政法规或者国家有关规定执行。
明列依据与办理记录核对
-/
def check_6a9c7b1d79ed_18 : Rule :=
  ⟨"公共信用信息的公示、保存期限，", .record, .rule, "依照法律、行政法规或者国家有关规定", "执行"⟩
theorem rule_6a9c7b1d79ed_18 (e : Evidence) :
    review check_6a9c7b1d79ed_18 e = .matched ↔ confirmed check_6a9c7b1d79ed_18 e :=
  matched_iff check_6a9c7b1d79ed_18 e
example : tests check_6a9c7b1d79ed_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文节选
第二十四条（节选）　具体折算按行业标准执行。
明列依据与办理记录核对
-/
def check_7b8bf3112d48_24 : Rule :=
  ⟨"具体折算", .record, .standard, "按行业标准", "执行"⟩
theorem rule_7b8bf3112d48_24 (e : Evidence) :
    review check_7b8bf3112d48_24 e = .matched ↔ confirmed check_7b8bf3112d48_24 e :=
  matched_iff check_7b8bf3112d48_24 e
example : tests check_7b8bf3112d48_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第九条（节选）　县级以上红十字会设立理事会、常务理事会和监事会，按照相关规定建立执行委员会。
明列依据与办理记录核对
-/
def check_ff18f64d3188_9 : Rule :=
  ⟨"县级以上红十字会设立理事会、常务理事会和监事会，", .record, .rule, "按照相关规定", "建立执行委员会"⟩
theorem rule_ff18f64d3188_9 (e : Evidence) :
    review check_ff18f64d3188_9 e = .matched ↔ confirmed check_ff18f64d3188_9 e :=
  matched_iff check_ff18f64d3188_9 e
example : tests check_ff18f64d3188_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第四条（节选）　统计调查对象应当按照国家和本省规定，真实、准确、完整、及时地提供统计调查所需的资料，
明列依据与办理记录核对
-/
def check_53e5fc70fc1e_4 : Rule :=
  ⟨"统计调查对象", .duty, .rule, "按照国家和本省规定", "真实、准确、完整、及时地提供统计调查所需的资料"⟩
theorem rule_53e5fc70fc1e_4 (e : Evidence) :
    review check_53e5fc70fc1e_4 e = .matched ↔ confirmed check_53e5fc70fc1e_4 e :=
  matched_iff check_53e5fc70fc1e_4 e
example : tests check_53e5fc70fc1e_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第二十九条（节选）　无法直接送达的，送达程序依照《中华人民共和国民事诉讼法》有关规定执行。
明列依据与办理记录核对
-/
def check_c7eb78371378_29 : Rule :=
  ⟨"无法直接送达的，送达程序", .record, .rule, "依照《中华人民共和国民事诉讼法》有关规定", "执行"⟩
theorem rule_c7eb78371378_29 (e : Evidence) :
    review check_c7eb78371378_29 e = .matched ↔ confirmed check_c7eb78371378_29 e :=
  matched_iff check_c7eb78371378_29 e
example : tests check_c7eb78371378_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第二十六条（节选）　快递业务按照《中华人民共和国邮政法》的有关规定，实行经营许可制度。
明列依据与办理记录核对
-/
def check_0a109722ec7b_26 : Rule :=
  ⟨"快递业务", .record, .rule, "按照《中华人民共和国邮政法》的有关规定", "实行经营许可制度"⟩
theorem rule_0a109722ec7b_26 (e : Evidence) :
    review check_0a109722ec7b_26 e = .matched ↔ confirmed check_0a109722ec7b_26 e :=
  matched_iff check_0a109722ec7b_26 e
example : tests check_0a109722ec7b_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第三十六条（节选）　邮政普遍服务业务范围内的邮件和汇款的损失赔偿，按照《中华人民共和国邮政法》的规定执行。
明列依据与办理记录核对
-/
def check_0a109722ec7b_36 : Rule :=
  ⟨"邮政普遍服务业务范围内的邮件和汇款的损失赔偿，", .record, .rule, "按照《中华人民共和国邮政法》的规定", "执行"⟩
theorem rule_0a109722ec7b_36 (e : Evidence) :
    review check_0a109722ec7b_36 e = .matched ↔ confirmed check_0a109722ec7b_36 e :=
  matched_iff check_0a109722ec7b_36 e
example : tests check_0a109722ec7b_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第三条（节选）　按照风景名胜资源的观赏、文化、科学价值和风景名胜区的环境质量、规模及游览条件，风景名胜区分为国家级风景名胜区和省级风景名胜区。
明列依据与办理记录核对
-/
def check_3b799e172a21_3 : Rule :=
  ⟨"", .record, .condition, "按照风景名胜资源的观赏、文化、科学价值和风景名胜区的环境质量、规模及游览条件", "风景名胜区分为国家级风景名胜区和省级风景名胜区"⟩
theorem rule_3b799e172a21_3 (e : Evidence) :
    review check_3b799e172a21_3 e = .matched ↔ confirmed check_3b799e172a21_3 e :=
  matched_iff check_3b799e172a21_3 e
example : tests check_3b799e172a21_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第十三条（节选）　省人民政府相关部门按照各自职责，编制本省黄河流域生态保护和高质量发展相关专项规划，
明列依据与办理记录核对
-/
def check_e0ce3311300c_13 : Rule :=
  ⟨"省人民政府相关部门", .record, .division, "按照各自职责", "编制本省黄河流域生态保护和高质量发展相关专项规划"⟩
theorem rule_e0ce3311300c_13 (e : Evidence) :
    review check_e0ce3311300c_13 e = .matched ↔ confirmed check_e0ce3311300c_13 e :=
  matched_iff check_e0ce3311300c_13 e
example : tests check_e0ce3311300c_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
