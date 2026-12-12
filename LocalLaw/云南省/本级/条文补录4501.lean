import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第四条（节选）　云龙水库保护区的具体范围，由省人民政府环境保护行政主管部门会同省人民政府水利、国土资源、卫生、住房城乡建设等行政主管部门提出划定方案，征求相关部门和昆明市人民政府、楚雄彝族自治州人民政府（以下简称楚雄州人民政府）意见，报省人民政府批准后公布实施。
报批后两项程序核对
-/
def check_59a511bca632_4 : Rule := ⟨"云龙水库保护区的具体范围，由省人民政府环境保护行政主管部门会同省人民政府水利、国土资源、卫生、住房城乡建设等行政主管部门提出划定方案，征求相关部门和昆明市人民政府、楚雄彝族自治州人民政府（以下简称楚雄州人民政府）意见，", "报", "省人民政府", .approval, .publish, some .implement⟩
theorem rule_59a511bca632_4 (e : Evidence) : review check_59a511bca632_4 e = .met ↔ inOrder check_59a511bca632_4 e :=
  ordered_iff check_59a511bca632_4 e
example : tests check_59a511bca632_4 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第十二条（节选）　相对集中行使行政处罚权的工作方案，由县人民政府拟定，分别报昆明市人民政府、楚雄州人民政府批准后执行。
报批后单项程序核对
-/
def check_59a511bca632_12 : Rule := ⟨"相对集中行使行政处罚权的工作方案，由县人民政府拟定，分别", "报", "昆明市人民政府、楚雄州人民政府", .approval, .execute, none⟩
theorem rule_59a511bca632_12 (e : Evidence) : review check_59a511bca632_12 e = .met ↔ inOrder check_59a511bca632_12 e :=
  ordered_iff check_59a511bca632_12 e
example : tests check_59a511bca632_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第十三条（节选）　省新型墙体材料行政主管部门应当根据国家产业政策及全省经济和社会发展的状况，会同有关部门拟定扩大使用新型墙体材料和禁止生产、使用粘土实心砖的范围和时限的具体方案，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_224995b3831f_13 : Rule := ⟨"省新型墙体材料行政主管部门应当根据国家产业政策及全省经济和社会发展的状况，会同有关部门拟定扩大使用新型墙体材料和禁止生产、使用粘土实心砖的范围和时限的具体方案，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_224995b3831f_13 (e : Evidence) : review check_224995b3831f_13 e = .met ↔ inOrder check_224995b3831f_13 e :=
  ordered_iff check_224995b3831f_13 e
example : tests check_224995b3831f_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第七条（节选）　跨州、市的江河湖泊流域综合规划和区域规划由省人民政府水行政主管部门会同省人民政府有关部门和有关州、市人民政府编制，报省人民政府或者其授权的部门批准后实施。
报批后单项程序核对
-/
def check_69744c08ff10_7 : Rule := ⟨"跨州、市的江河湖泊流域综合规划和区域规划由省人民政府水行政主管部门会同省人民政府有关部门和有关州、市人民政府编制，", "报", "省人民政府或者其授权的部门", .approval, .implement, none⟩
theorem rule_69744c08ff10_7 (e : Evidence) : review check_69744c08ff10_7 e = .met ↔ inOrder check_69744c08ff10_7 e :=
  ordered_iff check_69744c08ff10_7 e
example : tests check_69744c08ff10_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第八条（节选）　防洪、治涝、灌溉、供水、水资源保护、水土保持、节约用水、水力发电、航运、渔业、水污染防治、水上旅游开发和水文测验等专业规划由县级以上人民政府有关主管部门按照职责分工组织编制，在征求同级其他相关部门的意见后，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_69744c08ff10_8 : Rule := ⟨"防洪、治涝、灌溉、供水、水资源保护、水土保持、节约用水、水力发电、航运、渔业、水污染防治、水上旅游开发和水文测验等专业规划由县级以上人民政府有关主管部门按照职责分工组织编制，在征求同级其他相关部门的意见后，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_69744c08ff10_8 (e : Evidence) : review check_69744c08ff10_8 e = .met ↔ inOrder check_69744c08ff10_8 e :=
  ordered_iff check_69744c08ff10_8 e
example : tests check_69744c08ff10_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第十八条（节选）　流域集水面积大于1000平方千米的主要河流，流经重要城镇或者工业集中区域、水污染较严重的主要河流，重要湖泊及汇入湖泊的主要河流，库容大于5000万立方米和重点城市集中式供水水源地的水库的水功能区划由省人民政府水行政主管部门会同同级环境保护行政主管部门和有关部门拟定，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_69744c08ff10_18 : Rule := ⟨"流域集水面积大于1000平方千米的主要河流，流经重要城镇或者工业集中区域、水污染较严重的主要河流，重要湖泊及汇入湖泊的主要河流，库容大于5000万立方米和重点城市集中式供水水源地的水库的水功能区划由省人民政府水行政主管部门会同同级环境保护行政主管部门和有关部门拟定，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_69744c08ff10_18 (e : Evidence) : review check_69744c08ff10_18 e = .met ↔ inOrder check_69744c08ff10_18 e :=
  ordered_iff check_69744c08ff10_18 e
example : tests check_69744c08ff10_18 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第十五条（节选）　在旱情紧急情况下，跨行政区域的水量调度预案，由共同的上一级人民政府水行政主管部门商有关人民政府制订，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_a6530fa5b52f_15 : Rule := ⟨"在旱情紧急情况下，跨行政区域的水量调度预案，由共同的上一级人民政府水行政主管部门商有关人民政府制订，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_a6530fa5b52f_15 (e : Evidence) : review check_a6530fa5b52f_15 e = .met ↔ inOrder check_a6530fa5b52f_15 e :=
  ordered_iff check_a6530fa5b52f_15 e
example : tests check_a6530fa5b52f_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第三十四条（节选）　重大旱情经费的分配及使用计划报同级人民政府批准后执行。
报批后单项程序核对
-/
def check_a6530fa5b52f_34 : Rule := ⟨"重大旱情经费的分配及使用计划", "报", "同级人民政府", .approval, .execute, none⟩
theorem rule_a6530fa5b52f_34 (e : Evidence) : review check_a6530fa5b52f_34 e = .met ↔ inOrder check_a6530fa5b52f_34 e :=
  ordered_iff check_a6530fa5b52f_34 e
example : tests check_a6530fa5b52f_34 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第五条（节选）　湖滨生态红线和湖泊生态黄线由玉溪市人民政府按照规定划定，报省人民政府同意后实施。
报批后单项程序核对
-/
def check_825220ef7a38_5 : Rule := ⟨"湖滨生态红线和湖泊生态黄线由玉溪市人民政府按照规定划定，", "报", "省人民政府", .consent, .implement, none⟩
theorem rule_825220ef7a38_5 (e : Evidence) : review check_825220ef7a38_5 e = .met ↔ inOrder check_825220ef7a38_5 e :=
  ordered_iff check_825220ef7a38_5 e
example : tests check_825220ef7a38_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第四十条（节选）　具体组建方案和管理办法由省发展改革部门会同有关行政主管部门制定，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_9f542fa7761f_40 : Rule := ⟨"具体组建方案和管理办法由省发展改革部门会同有关行政主管部门制定，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_9f542fa7761f_40 (e : Evidence) : review check_9f542fa7761f_40 e = .met ↔ inOrder check_9f542fa7761f_40 e :=
  ordered_iff check_9f542fa7761f_40 e
example : tests check_9f542fa7761f_40 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第十二条（节选）　州（市）无线电管理机构根据无线电电磁环境保护规划和国家标准、行业标准划定保护区，并征求发展改革、规划（建设）、环境保护等行政主管部门的意见，报本级人民政府批准后予以公告。
报批后单项程序核对
-/
def check_7de1530649c5_12 : Rule := ⟨"州（市）无线电管理机构根据无线电电磁环境保护规划和国家标准、行业标准划定保护区，并征求发展改革、规划（建设）、环境保护等行政主管部门的意见，", "报", "本级人民政府", .approval, .announce, none⟩
theorem rule_7de1530649c5_12 (e : Evidence) : review check_7de1530649c5_12 e = .met ↔ inOrder check_7de1530649c5_12 e :=
  ordered_iff check_7de1530649c5_12 e
example : tests check_7de1530649c5_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第五条（节选）　湖滨生态红线和湖泊生态黄线由玉溪市人民政府按照规定划定，报省人民政府同意后实施。
报批后单项程序核对
-/
def check_ca9129c41251_5 : Rule := ⟨"湖滨生态红线和湖泊生态黄线由玉溪市人民政府按照规定划定，", "报", "省人民政府", .consent, .implement, none⟩
theorem rule_ca9129c41251_5 (e : Evidence) : review check_ca9129c41251_5 e = .met ↔ inOrder check_ca9129c41251_5 e :=
  ordered_iff check_ca9129c41251_5 e
example : tests check_ca9129c41251_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第五条（节选）　湖滨生态红线和湖泊生态黄线由玉溪市人民政府按照规定划定，报省人民政府同意后实施。
报批后单项程序核对
-/
def check_3987c82b6028_5 : Rule := ⟨"湖滨生态红线和湖泊生态黄线由玉溪市人民政府按照规定划定，", "报", "省人民政府", .consent, .implement, none⟩
theorem rule_3987c82b6028_5 (e : Evidence) : review check_3987c82b6028_5 e = .met ↔ inOrder check_3987c82b6028_5 e :=
  ordered_iff check_3987c82b6028_5 e
example : tests check_3987c82b6028_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第八条（节选）　建立林木种质资源库、林木种质资源保护区或者林木种质资源保护地，由林木种子管理机构拟定保护范围和保护方案，报同级林业主管部门批准后组织实施。
报批后单项程序核对
-/
def check_b940776861cd_8 : Rule := ⟨"建立林木种质资源库、林木种质资源保护区或者林木种质资源保护地，由林木种子管理机构拟定保护范围和保护方案，", "报", "同级林业主管部门", .approval, .organize, none⟩
theorem rule_b940776861cd_8 (e : Evidence) : review check_b940776861cd_8 e = .met ↔ inOrder check_b940776861cd_8 e :=
  ordered_iff check_b940776861cd_8 e
example : tests check_b940776861cd_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第五条（节选）　湖滨生态红线和湖泊生态黄线由丽江市（以下简称市）人民政府按照规定划定，报省人民政府同意后实施。
报批后单项程序核对
-/
def check_73344a18beca_5 : Rule := ⟨"湖滨生态红线和湖泊生态黄线由丽江市（以下简称市）人民政府按照规定划定，", "报", "省人民政府", .consent, .implement, none⟩
theorem rule_73344a18beca_5 (e : Evidence) : review check_73344a18beca_5 e = .met ↔ inOrder check_73344a18beca_5 e :=
  ordered_iff check_73344a18beca_5 e
example : tests check_73344a18beca_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第六条（节选）　湖滨生态红线和湖泊生态黄线由昆明市人民政府按照规定划定，报省人民政府同意后实施。
报批后单项程序核对
-/
def check_d6c95ee6fdca_6 : Rule := ⟨"湖滨生态红线和湖泊生态黄线由昆明市人民政府按照规定划定，", "报", "省人民政府", .consent, .implement, none⟩
theorem rule_d6c95ee6fdca_6 (e : Evidence) : review check_d6c95ee6fdca_6 e = .met ↔ inOrder check_d6c95ee6fdca_6 e :=
  ordered_iff check_d6c95ee6fdca_6 e
example : tests check_d6c95ee6fdca_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第五条（节选）　湖滨生态红线和湖泊生态黄线由丽江市人民政府按照规定划定，报省人民政府同意后实施。
报批后单项程序核对
-/
def check_aa0082819e1f_5 : Rule := ⟨"湖滨生态红线和湖泊生态黄线由丽江市人民政府按照规定划定，", "报", "省人民政府", .consent, .implement, none⟩
theorem rule_aa0082819e1f_5 (e : Evidence) : review check_aa0082819e1f_5 e = .met ↔ inOrder check_aa0082819e1f_5 e :=
  ordered_iff check_aa0082819e1f_5 e
example : tests check_aa0082819e1f_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第十五条（节选）　自然保护区建立后由林业草原行政主管部门负责组织编制总体规划，按自然保护区的级别报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_8c9a3280ebba_15 : Rule := ⟨"自然保护区建立后由林业草原行政主管部门负责组织编制总体规划，按自然保护区的级别", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_8c9a3280ebba_15 (e : Evidence) : review check_8c9a3280ebba_15 e = .met ↔ inOrder check_8c9a3280ebba_15 e :=
  ordered_iff check_8c9a3280ebba_15 e
example : tests check_8c9a3280ebba_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第五条（节选）　湖滨生态红线和湖泊生态黄线由昆明市人民政府按照规定划定，报省人民政府同意后实施。
报批后单项程序核对
-/
def check_a6c1c93fcfac_5 : Rule := ⟨"湖滨生态红线和湖泊生态黄线由昆明市人民政府按照规定划定，", "报", "省人民政府", .consent, .implement, none⟩
theorem rule_a6c1c93fcfac_5 (e : Evidence) : review check_a6c1c93fcfac_5 e = .met ↔ inOrder check_a6c1c93fcfac_5 e :=
  ordered_iff check_a6c1c93fcfac_5 e
example : tests check_a6c1c93fcfac_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
