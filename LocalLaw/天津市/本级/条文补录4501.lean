import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第十六条（节选）　住房公积金的缴存比例，由市住房公积金管理委员会依照国家规定拟订，报市人民政府批准后执行。
报批后单项程序核对
-/
def check_545467a8a381_16 : Rule := ⟨"住房公积金的缴存比例，由市住房公积金管理委员会依照国家规定拟订，", "报", "市人民政府", .approval, .execute, none⟩
theorem rule_545467a8a381_16 (e : Evidence) : review check_545467a8a381_16 e = .met ↔ inOrder check_545467a8a381_16 e :=
  ordered_iff check_545467a8a381_16 e
example : tests check_545467a8a381_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第三十六条（节选）　市和区电力管理部门负责组织供电企业制定本地区电力供需平衡方案、应急预案和事故限电、停电序位，经市电力行政主管部门综合平衡，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_1932c9dd51bc_36 : Rule := ⟨"市和区电力管理部门负责组织供电企业制定本地区电力供需平衡方案、应急预案和事故限电、停电序位，经市电力行政主管部门综合平衡，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_1932c9dd51bc_36 (e : Evidence) : review check_1932c9dd51bc_36 e = .met ↔ inOrder check_1932c9dd51bc_36 e :=
  ordered_iff check_1932c9dd51bc_36 e
example : tests check_1932c9dd51bc_36 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第十二条（节选）　市文化主管部门应当根据本市基本公共文化服务实施标准，结合经济社会发展水平、人口分布和结构、环境条件、文化特色以及公共文化事业发展的需要，编制天津市公共文化设施专项规划，并征求公众意见，报市人民政府审批后实施。
报批后单项程序核对
-/
def check_41fc1e2ce7db_12 : Rule := ⟨"市文化主管部门应当根据本市基本公共文化服务实施标准，结合经济社会发展水平、人口分布和结构、环境条件、文化特色以及公共文化事业发展的需要，编制天津市公共文化设施专项规划，并征求公众意见，", "报", "市人民政府", .examination, .implement, none⟩
theorem rule_41fc1e2ce7db_12 (e : Evidence) : review check_41fc1e2ce7db_12 e = .met ↔ inOrder check_41fc1e2ce7db_12 e :=
  ordered_iff check_41fc1e2ce7db_12 e
example : tests check_41fc1e2ce7db_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第九条（节选）　市电信管理部门会同市规划、工业和信息化、国土房管、建设等部门，依据本市城市总体规划、土地利用总体规划、通信行业发展规划和有关标准规范，组织编制全市公共电信基础设施专项规划，报市人民政府批准后组织实施。
报批后单项程序核对
-/
def check_ee90328799ee_9 : Rule := ⟨"市电信管理部门会同市规划、工业和信息化、国土房管、建设等部门，依据本市城市总体规划、土地利用总体规划、通信行业发展规划和有关标准规范，组织编制全市公共电信基础设施专项规划，", "报", "市人民政府", .approval, .organize, none⟩
theorem rule_ee90328799ee_9 (e : Evidence) : review check_ee90328799ee_9 e = .met ↔ inOrder check_ee90328799ee_9 e :=
  ordered_iff check_ee90328799ee_9 e
example : tests check_ee90328799ee_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第十五条（节选）　申报历史文化名镇、名村，由区人民政府提出申请，经市规划资源部门会同市文化和旅游部门组织有关部门、专家进行论证，提出审查意见，报市人民政府批准后公布，
报批后单项程序核对
-/
def check_cb0a147a2168_15 : Rule := ⟨"申报历史文化名镇、名村，由区人民政府提出申请，经市规划资源部门会同市文化和旅游部门组织有关部门、专家进行论证，提出审查意见，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_cb0a147a2168_15 (e : Evidence) : review check_cb0a147a2168_15 e = .met ↔ inOrder check_cb0a147a2168_15 e :=
  ordered_iff check_cb0a147a2168_15 e
example : tests check_cb0a147a2168_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第四十九条（节选）　林区的范围由林业行政主管部门划定，报市人民政府批准后公布。
报批后单项程序核对
-/
def check_2e2c415bb730_49 : Rule := ⟨"林区的范围由林业行政主管部门划定，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_2e2c415bb730_49 (e : Evidence) : review check_2e2c415bb730_49 e = .met ↔ inOrder check_2e2c415bb730_49 e :=
  ordered_iff check_2e2c415bb730_49 e
example : tests check_2e2c415bb730_49 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第八条（节选）　市水行政主管部门根据水土流失调查结果，拟定水土流失重点预防区和水土流失重点治理区，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_7f837aac0764_8 : Rule := ⟨"市水行政主管部门根据水土流失调查结果，拟定水土流失重点预防区和水土流失重点治理区，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_7f837aac0764_8 (e : Evidence) : review check_7f837aac0764_8 e = .met ↔ inOrder check_7f837aac0764_8 e :=
  ordered_iff check_7f837aac0764_8 e
example : tests check_7f837aac0764_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第九条（节选）　市水行政主管部门依据本市用水总量和用水强度控制指标，结合各区实际，制定各区用水总量和用水强度控制指标，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_47bcc89184c6_9 : Rule := ⟨"市水行政主管部门依据本市用水总量和用水强度控制指标，结合各区实际，制定各区用水总量和用水强度控制指标，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_47bcc89184c6_9 (e : Evidence) : review check_47bcc89184c6_9 e = .met ↔ inOrder check_47bcc89184c6_9 e :=
  ordered_iff check_47bcc89184c6_9 e
example : tests check_47bcc89184c6_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第二十条（节选）　市房地产交易行政主管部门根据本市房地产市场价格拟定房地产市场交易指导价格，报市人民政府批准后发布。
报批后单项程序核对
-/
def check_fd2c5a07b0f7_20 : Rule := ⟨"市房地产交易行政主管部门根据本市房地产市场价格拟定房地产市场交易指导价格，", "报", "市人民政府", .approval, .release, none⟩
theorem rule_fd2c5a07b0f7_20 (e : Evidence) : review check_fd2c5a07b0f7_20 e = .met ↔ inOrder check_fd2c5a07b0f7_20 e :=
  ordered_iff check_fd2c5a07b0f7_20 e
example : tests check_fd2c5a07b0f7_20 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第七条（节选）　市发展和改革部门会同有关行政主管部门，根据有关法律、法规和本市实际情况，制定本条例第四条、第五条和第六条所列项目的具体范围和规模标准，报市人民政府批准后施行。
报批后单项程序核对
-/
def check_ace1addfd1ec_7 : Rule := ⟨"市发展和改革部门会同有关行政主管部门，根据有关法律、法规和本市实际情况，制定本条例第四条、第五条和第六条所列项目的具体范围和规模标准，", "报", "市人民政府", .approval, .commence, none⟩
theorem rule_ace1addfd1ec_7 (e : Evidence) : review check_ace1addfd1ec_7 e = .met ↔ inOrder check_ace1addfd1ec_7 e :=
  ordered_iff check_ace1addfd1ec_7 e
example : tests check_ace1addfd1ec_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第十六条（节选）　市人民政府依法建立跨行业、跨地区的综合性的市评标专家库，具体组建方案由市发展和改革部门会同有关部门制定，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_ace1addfd1ec_16 : Rule := ⟨"市人民政府依法建立跨行业、跨地区的综合性的市评标专家库，具体组建方案由市发展和改革部门会同有关部门制定，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_ace1addfd1ec_16 (e : Evidence) : review check_ace1addfd1ec_16 e = .met ↔ inOrder check_ace1addfd1ec_16 e :=
  ordered_iff check_ace1addfd1ec_16 e
example : tests check_ace1addfd1ec_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第十九条（节选）　民办学校的校长依照法律、行政法规以及聘任合同的规定，负责学校日常管理工作，有权提出职工工资、福利方案，编制经费预算、决算方案，报学校决策机构批准后执行；
报批后单项程序核对
-/
def check_34d0618c519f_19 : Rule := ⟨"民办学校的校长依照法律、行政法规以及聘任合同的规定，负责学校日常管理工作，有权提出职工工资、福利方案，编制经费预算、决算方案，", "报", "学校决策机构", .approval, .execute, none⟩
theorem rule_34d0618c519f_19 (e : Evidence) : review check_34d0618c519f_19 e = .met ↔ inOrder check_34d0618c519f_19 e :=
  ordered_iff check_34d0618c519f_19 e
example : tests check_34d0618c519f_19 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第三十五条（节选）　饮用水水源保护区的划定，由有关区人民政府按照国家有关规定提出划定方案，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_6796228f520e_35 : Rule := ⟨"饮用水水源保护区的划定，由有关区人民政府按照国家有关规定提出划定方案，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_6796228f520e_35 (e : Evidence) : review check_6796228f520e_35 e = .met ↔ inOrder check_6796228f520e_35 e :=
  ordered_iff check_6796228f520e_35 e
example : tests check_6796228f520e_35 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第十三条（节选）　市规划资源部门应当会同市发展改革等部门，根据国家基础测绘规划和本市实际情况，组织编制本市基础测绘规划，报市人民政府批准后组织实施。
报批后单项程序核对
-/
def check_fdd73ddfb5d6_13 : Rule := ⟨"市规划资源部门应当会同市发展改革等部门，根据国家基础测绘规划和本市实际情况，组织编制本市基础测绘规划，", "报", "市人民政府", .approval, .organize, none⟩
theorem rule_fdd73ddfb5d6_13 (e : Evidence) : review check_fdd73ddfb5d6_13 e = .met ↔ inOrder check_fdd73ddfb5d6_13 e :=
  ordered_iff check_fdd73ddfb5d6_13 e
example : tests check_fdd73ddfb5d6_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第十六条（节选）　乡、镇和街道区域界线的标准画法图，由市民政部门与市规划资源部门共同拟定，报市人民政府批准后公布。
报批后单项程序核对
-/
def check_fdd73ddfb5d6_16 : Rule := ⟨"乡、镇和街道区域界线的标准画法图，由市民政部门与市规划资源部门共同拟定，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_fdd73ddfb5d6_16 (e : Evidence) : review check_fdd73ddfb5d6_16 e = .met ↔ inOrder check_fdd73ddfb5d6_16 e :=
  ordered_iff check_fdd73ddfb5d6_16 e
example : tests check_fdd73ddfb5d6_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第十六条（节选）　通过招标、拍卖或者挂牌方式出让海域使用权的，海洋行政主管部门应当组织开展海域使用论证、价格评估、海籍调查等工作，拟定出让方案，征求有关部门的意见，报有审批权的人民政府批准后组织实施。
报批后单项程序核对
-/
def check_8d1b01266d62_16 : Rule := ⟨"通过招标、拍卖或者挂牌方式出让海域使用权的，海洋行政主管部门应当组织开展海域使用论证、价格评估、海籍调查等工作，拟定出让方案，征求有关部门的意见，", "报", "有审批权的人民政府", .approval, .organize, none⟩
theorem rule_8d1b01266d62_16 (e : Evidence) : review check_8d1b01266d62_16 e = .met ↔ inOrder check_8d1b01266d62_16 e :=
  ordered_iff check_8d1b01266d62_16 e
example : tests check_8d1b01266d62_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第三十九条（节选）　市商务部门会同市城市管理、财政等部门，编制低值可回收物目录，制定推动低值可回收物资源化利用鼓励政策，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_97e8557f0368_39 : Rule := ⟨"市商务部门会同市城市管理、财政等部门，编制低值可回收物目录，制定推动低值可回收物资源化利用鼓励政策，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_97e8557f0368_39 (e : Evidence) : review check_97e8557f0368_39 e = .met ↔ inOrder check_97e8557f0368_39 e :=
  ordered_iff check_97e8557f0368_39 e
example : tests check_97e8557f0368_39 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第十一条（节选）　市发展改革、经济和信息化部门会同建设、交通等行政管理部门和机关事务工作主管部门，编制本市节能中长期专项规划，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_bd5974a5473a_11 : Rule := ⟨"市发展改革、经济和信息化部门会同建设、交通等行政管理部门和机关事务工作主管部门，编制本市节能中长期专项规划，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_bd5974a5473a_11 (e : Evidence) : review check_bd5974a5473a_11 e = .met ↔ inOrder check_bd5974a5473a_11 e :=
  ordered_iff check_bd5974a5473a_11 e
example : tests check_bd5974a5473a_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第十三条（节选）　区人民政府按照国家有关规定提出饮用水水源保护区划定方案，报市人民政府批准后向社会公告。
报批后单项程序核对
-/
def check_9a1738c56eb8_13 : Rule := ⟨"区人民政府按照国家有关规定提出饮用水水源保护区划定方案，", "报", "市人民政府", .approval, .announce, none⟩
theorem rule_9a1738c56eb8_13 (e : Evidence) : review check_9a1738c56eb8_13 e = .met ↔ inOrder check_9a1738c56eb8_13 e :=
  ordered_iff check_9a1738c56eb8_13 e
example : tests check_9a1738c56eb8_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第六十六条（节选）　食品小作坊、小餐饮、食品摊贩监督管理的具体实施办法，由市食品安全监督管理部门制定，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_19272fb95564_66 : Rule := ⟨"食品小作坊、小餐饮、食品摊贩监督管理的具体实施办法，由市食品安全监督管理部门制定，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_19272fb95564_66 (e : Evidence) : review check_19272fb95564_66 e = .met ↔ inOrder check_19272fb95564_66 e :=
  ordered_iff check_19272fb95564_66 e
example : tests check_19272fb95564_66 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
