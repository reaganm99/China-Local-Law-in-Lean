import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第三十一条（节选）　在建设控制区内有违反本条例第十五条、第十六条、第十九条规定行为的，由政府有关部门或云台山景区管理委员会依法处罚。
机关承办候选逐项核对
-/
def check_9d14d090eaf7_31 : Rule :=
  ⟨"在建设控制区内有违反本条例第十五条、第十六条、第十九条规定行为的，", "政府有关部门", "云台山景区管理委员会", "依法处罚"⟩
theorem rule_9d14d090eaf7_31 (e : Evidence) :
    review check_9d14d090eaf7_31 e = .found ↔ (e check_9d14d090eaf7_31).applicable = .yes ∧
      (documented check_9d14d090eaf7_31 e check_9d14d090eaf7_31.first ∨ documented check_9d14d090eaf7_31 e check_9d14d090eaf7_31.second) :=
  found_iff check_9d14d090eaf7_31 e
example : tests check_9d14d090eaf7_31 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第四十条（节选）　本条例规定的行政处罚由产品质量监督部门或者工商行政管理部门按照职责权限实施。
机关承办候选逐项核对
-/
def check_b58a1ca4ad30_40 : Rule :=
  ⟨"本条例规定的行政处罚", "产品质量监督部门", "工商行政管理部门", "按照职责权限实施"⟩
theorem rule_b58a1ca4ad30_40 (e : Evidence) :
    review check_b58a1ca4ad30_40 e = .found ↔ (e check_b58a1ca4ad30_40).applicable = .yes ∧
      (documented check_b58a1ca4ad30_40 e check_b58a1ca4ad30_40.first ∨ documented check_b58a1ca4ad30_40 e check_b58a1ca4ad30_40.second) :=
  found_iff check_b58a1ca4ad30_40 e
example : tests check_b58a1ca4ad30_40 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第二十一条（节选）　省人大常委会全体会议听取议案说明后，由分组会议或者联组会议进行审议，
会议承办候选逐项核对
-/
def check_eeb93629a5ec_21 : Rule :=
  ⟨"省人大常委会全体会议听取议案说明后，", "分组会议", "联组会议", "进行审议"⟩
theorem rule_eeb93629a5ec_21 (e : Evidence) :
    review check_eeb93629a5ec_21 e = .found ↔ (e check_eeb93629a5ec_21).applicable = .yes ∧
      (documented check_eeb93629a5ec_21 e check_eeb93629a5ec_21.first ∨ documented check_eeb93629a5ec_21 e check_eeb93629a5ec_21.second) :=
  found_iff check_eeb93629a5ec_21 e
example : tests check_eeb93629a5ec_21 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第三十四条（节选）　职工董事、职工监事、职工代表违背职工（代表）大会决议，失职渎职，损害职工民主权利的，由所在单位或者有关部门根据情节轻重，
机关承办候选逐项核对
-/
def check_f0fc8ef0cdff_34 : Rule :=
  ⟨"职工董事、职工监事、职工代表违背职工（代表）大会决议，失职渎职，损害职工民主权利的，", "所在单位", "有关部门", "根据情节轻重"⟩
theorem rule_f0fc8ef0cdff_34 (e : Evidence) :
    review check_f0fc8ef0cdff_34 e = .found ↔ (e check_f0fc8ef0cdff_34).applicable = .yes ∧
      (documented check_f0fc8ef0cdff_34 e check_f0fc8ef0cdff_34.first ∨ documented check_f0fc8ef0cdff_34 e check_f0fc8ef0cdff_34.second) :=
  found_iff check_f0fc8ef0cdff_34 e
example : tests check_f0fc8ef0cdff_34 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第三十七条（节选）　村道用地范围由村民委员会通过村民会议或者村民代表会议确定。
会议承办候选逐项核对
-/
def check_9104310cc12f_37 : Rule :=
  ⟨"村道用地范围", "村民委员会通过村民会议", "村民代表会议", "确定"⟩
theorem rule_9104310cc12f_37 (e : Evidence) :
    review check_9104310cc12f_37 e = .found ↔ (e check_9104310cc12f_37).applicable = .yes ∧
      (documented check_9104310cc12f_37 e check_9104310cc12f_37.first ∨ documented check_9104310cc12f_37 e check_9104310cc12f_37.second) :=
  found_iff check_9104310cc12f_37 e
example : tests check_9104310cc12f_37 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第二十四条（节选）　代表对答复不满意的，由本级人民代表大会常务委员会或者乡（镇）人民代表大会主席团责成有关机关和组织再作答复。
机关承办候选逐项核对
-/
def check_79487aff9e8d_24 : Rule :=
  ⟨"代表对答复不满意的，", "本级人民代表大会常务委员会", "乡（镇）人民代表大会主席团", "责成有关机关和组织再作答复"⟩
theorem rule_79487aff9e8d_24 (e : Evidence) :
    review check_79487aff9e8d_24 e = .found ↔ (e check_79487aff9e8d_24).applicable = .yes ∧
      (documented check_79487aff9e8d_24 e check_79487aff9e8d_24.first ∨ documented check_79487aff9e8d_24 e check_79487aff9e8d_24.second) :=
  found_iff check_79487aff9e8d_24 e
example : tests check_79487aff9e8d_24 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第五十二条（节选）　当选代表名单由选举委员会或者人民代表大会主席团予以公布。
机关承办候选逐项核对
-/
def check_e172c3ca7463_52 : Rule :=
  ⟨"当选代表名单", "选举委员会", "人民代表大会主席团", "予以公布"⟩
theorem rule_e172c3ca7463_52 (e : Evidence) :
    review check_e172c3ca7463_52 e = .found ↔ (e check_e172c3ca7463_52).applicable = .yes ∧
      (documented check_e172c3ca7463_52 e check_e172c3ca7463_52.first ∨ documented check_e172c3ca7463_52 e check_e172c3ca7463_52.second) :=
  found_iff check_e172c3ca7463_52 e
example : tests check_e172c3ca7463_52 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第二十二条（节选）　由城市人民政府城乡规划主管部门或者镇人民政府依据城市总体规划、镇总体规划组织编制该区域的控制性详细规划。
机关承办候选逐项核对
-/
def check_dfa23be1148e_22 : Rule :=
  ⟨"", "城市人民政府城乡规划主管部门", "镇人民政府", "依据城市总体规划、镇总体规划组织编制该区域的控制性详细规划"⟩
theorem rule_dfa23be1148e_22 (e : Evidence) :
    review check_dfa23be1148e_22 e = .found ↔ (e check_dfa23be1148e_22).applicable = .yes ∧
      (documented check_dfa23be1148e_22 e check_dfa23be1148e_22.first ∨ documented check_dfa23be1148e_22 e check_dfa23be1148e_22.second) :=
  found_iff check_dfa23be1148e_22 e
example : tests check_dfa23be1148e_22 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第八条（节选）　对在政府非税收入管理工作中做出突出贡献或者举报违法行为有功的单位和个人，由县级以上人民政府或者其财政部门给予表彰、奖励。
机关承办候选逐项核对
-/
def check_f9862573d194_8 : Rule :=
  ⟨"对在政府非税收入管理工作中做出突出贡献或者举报违法行为有功的单位和个人，", "县级以上人民政府", "其财政部门", "给予表彰、奖励"⟩
theorem rule_f9862573d194_8 (e : Evidence) :
    review check_f9862573d194_8 e = .found ↔ (e check_f9862573d194_8).applicable = .yes ∧
      (documented check_f9862573d194_8 e check_f9862573d194_8.first ∨ documented check_f9862573d194_8 e check_f9862573d194_8.second) :=
  found_iff check_f9862573d194_8 e
example : tests check_f9862573d194_8 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第四十四条（节选）　违反本条例第十一条第二款、第二十一条第一款规定的，由机场所在地县级以上人民政府或者有关部门责令限期清除、处理。
机关承办候选逐项核对
-/
def check_4f52c375c26f_44 : Rule :=
  ⟨"违反本条例第十一条第二款、第二十一条第一款规定的，", "机场所在地县级以上人民政府", "有关部门", "责令限期清除、处理"⟩
theorem rule_4f52c375c26f_44 (e : Evidence) :
    review check_4f52c375c26f_44 e = .found ↔ (e check_4f52c375c26f_44).applicable = .yes ∧
      (documented check_4f52c375c26f_44 e check_4f52c375c26f_44.first ∨ documented check_4f52c375c26f_44 e check_4f52c375c26f_44.second) :=
  found_iff check_4f52c375c26f_44 e
example : tests check_4f52c375c26f_44 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第七十三条（节选）　协商不成的，由其共同的上级人民政府或者相关主管部门协调解决。
机关承办候选逐项核对
-/
def check_59572cad7cb7_73 : Rule :=
  ⟨"协商不成的，", "其共同的上级人民政府", "相关主管部门", "协调解决"⟩
theorem rule_59572cad7cb7_73 (e : Evidence) :
    review check_59572cad7cb7_73 e = .found ↔ (e check_59572cad7cb7_73).applicable = .yes ∧
      (documented check_59572cad7cb7_73 e check_59572cad7cb7_73.first ∨ documented check_59572cad7cb7_73 e check_59572cad7cb7_73.second) :=
  found_iff check_59572cad7cb7_73 e
example : tests check_59572cad7cb7_73 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第十九条（节选）　省级湿地自然保护区的建立，由湿地自然保护区所在地省辖市人民政府或者省人民政府林业部门提出申请，
机关承办候选逐项核对
-/
def check_759913f3cad4_19 : Rule :=
  ⟨"省级湿地自然保护区的建立，", "湿地自然保护区所在地省辖市人民政府", "省人民政府林业部门", "提出申请"⟩
theorem rule_759913f3cad4_19 (e : Evidence) :
    review check_759913f3cad4_19 e = .found ↔ (e check_759913f3cad4_19).applicable = .yes ∧
      (documented check_759913f3cad4_19 e check_759913f3cad4_19.first ∨ documented check_759913f3cad4_19 e check_759913f3cad4_19.second) :=
  found_iff check_759913f3cad4_19 e
example : tests check_759913f3cad4_19 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第三十七条（节选）　违反本条例第二十一条规定，无烟草专卖零售许可证经营烟草制品零售业务的，由市场监督管理部门或者烟草专卖行政主管部门责令停止经营烟草制品零售业务，
机关承办候选逐项核对
-/
def check_c80d7d012819_37 : Rule :=
  ⟨"违反本条例第二十一条规定，无烟草专卖零售许可证经营烟草制品零售业务的，", "市场监督管理部门", "烟草专卖行政主管部门", "责令停止经营烟草制品零售业务"⟩
theorem rule_c80d7d012819_37 (e : Evidence) :
    review check_c80d7d012819_37 e = .found ↔ (e check_c80d7d012819_37).applicable = .yes ∧
      (documented check_c80d7d012819_37 e check_c80d7d012819_37.first ∨ documented check_c80d7d012819_37 e check_c80d7d012819_37.second) :=
  found_iff check_c80d7d012819_37 e
example : tests check_c80d7d012819_37 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第七条（节选）　对贯彻执行本条例成绩突出的单位和个人以及检举、协助查处违反本条例的案件的有功人员，由县级以上人民政府或其盐业行政主管部门给予表彰或奖励。
机关承办候选逐项核对
-/
def check_8dffd0848354_7 : Rule :=
  ⟨"对贯彻执行本条例成绩突出的单位和个人以及检举、协助查处违反本条例的案件的有功人员，", "县级以上人民政府", "其盐业行政主管部门", "给予表彰或奖励"⟩
theorem rule_8dffd0848354_7 (e : Evidence) :
    review check_8dffd0848354_7 e = .found ↔ (e check_8dffd0848354_7).applicable = .yes ∧
      (documented check_8dffd0848354_7 e check_8dffd0848354_7.first ∨ documented check_8dffd0848354_7 e check_8dffd0848354_7.second) :=
  found_iff check_8dffd0848354_7 e
example : tests check_8dffd0848354_7 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第六十一条（节选）　实验区在改革创新中需要修改或者暂停适用有关地方性法规的，由省人民代表大会或者其常务委员会决定。
机关承办候选逐项核对
-/
def check_06a9b1e47c9b_61 : Rule :=
  ⟨"实验区在改革创新中需要修改或者暂停适用有关地方性法规的，", "省人民代表大会", "其常务委员会", "决定"⟩
theorem rule_06a9b1e47c9b_61 (e : Evidence) :
    review check_06a9b1e47c9b_61 e = .found ↔ (e check_06a9b1e47c9b_61).applicable = .yes ∧
      (documented check_06a9b1e47c9b_61 e check_06a9b1e47c9b_61.first ∨ documented check_06a9b1e47c9b_61 e check_06a9b1e47c9b_61.second) :=
  found_iff check_06a9b1e47c9b_61 e
example : tests check_06a9b1e47c9b_61 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
