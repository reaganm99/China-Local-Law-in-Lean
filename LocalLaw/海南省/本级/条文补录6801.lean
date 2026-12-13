import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第三条（节选）　省旅游发展委员会牵头负责国际旅游岛建设规划编制、旅游资源管理和旅游项目审核的统筹协调工作。
分工和事项分别核对
-/
def check_9227e2f3ffe9_3 : Rule :=
  ⟨"省旅游发展委员会", "牵头", .responsible, none, "国际旅游岛建设规划编制、旅游资源管理和旅游项目审核的统筹协调工作"⟩
theorem rule_9227e2f3ffe9_3 (e : Evidence) :
    review check_9227e2f3ffe9_3 e = .matched ↔ confirmed check_9227e2f3ffe9_3 e :=
  matched_iff check_9227e2f3ffe9_3 e
example : tests check_9227e2f3ffe9_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第十六条（节选）　省市场监督管理部门负责对产品质量检验机构按国家有关规定进行考核，
分工和事项分别核对
-/
def check_817c99c75cae_16 : Rule :=
  ⟨"省市场监督管理部门", "", .responsible, none, "对产品质量检验机构按国家有关规定进行考核"⟩
theorem rule_817c99c75cae_16 (e : Evidence) :
    review check_817c99c75cae_16 e = .matched ↔ confirmed check_817c99c75cae_16 e :=
  matched_iff check_817c99c75cae_16 e
example : tests check_817c99c75cae_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第十二条（节选）　省人大常委会人事任免工作机构负责对拟任命的人员进行法律知识测验，
分工和事项分别核对
-/
def check_172da9795a45_12 : Rule :=
  ⟨"省人大常委会人事任免工作机构", "", .responsible, none, "对拟任命的人员进行法律知识测验"⟩
theorem rule_172da9795a45_12 (e : Evidence) :
    review check_172da9795a45_12 e = .matched ↔ confirmed check_172da9795a45_12 e :=
  matched_iff check_172da9795a45_12 e
example : tests check_172da9795a45_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第九条（节选）　省人大常委会组织开展的执法检查、专题调研等活动，
分工和事项分别核对
-/
def check_fcd7e591397f_9 : Rule :=
  ⟨"省人大常委会", "", .organize, none, "开展的执法检查、专题调研等活动"⟩
theorem rule_fcd7e591397f_9 (e : Evidence) :
    review check_fcd7e591397f_9 e = .matched ↔ confirmed check_fcd7e591397f_9 e :=
  matched_iff check_fcd7e591397f_9 e
example : tests check_fcd7e591397f_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第十六条（节选）　农业机械教育培训机构负责培养农业机械驾驶、操作、维修及管理人员，
分工和事项分别核对
-/
def check_3f7d5215997a_16 : Rule :=
  ⟨"农业机械教育培训机构", "", .responsible, none, "培养农业机械驾驶、操作、维修及管理人员"⟩
theorem rule_3f7d5215997a_16 (e : Evidence) :
    review check_3f7d5215997a_16 e = .matched ↔ confirmed check_3f7d5215997a_16 e :=
  matched_iff check_3f7d5215997a_16 e
example : tests check_3f7d5215997a_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第五条（节选）　县级以上侨务主管部门负责建立本级侨务联席会议制度等侨务工作协调机制，
分工和事项分别核对
-/
def check_ce186ae79d0c_5 : Rule :=
  ⟨"县级以上侨务主管部门", "", .responsible, none, "建立本级侨务联席会议制度等侨务工作协调机制"⟩
theorem rule_ce186ae79d0c_5 (e : Evidence) :
    review check_ce186ae79d0c_5 e = .matched ↔ confirmed check_ce186ae79d0c_5 e :=
  matched_iff check_ce186ae79d0c_5 e
example : tests check_ce186ae79d0c_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第五条（节选）　县级以上人大常委会预算工作机构协助本级人民代表大会财政经济委员会承担预算审查监督的具体工作。
分工和事项分别核对
-/
def check_3becb9c2f46d_5 : Rule :=
  ⟨"县级以上人大常委会预算工作机构", "", .assist, none, "本级人民代表大会财政经济委员会承担预算审查监督的具体工作"⟩
theorem rule_3becb9c2f46d_5 (e : Evidence) :
    review check_3becb9c2f46d_5 e = .matched ↔ confirmed check_3becb9c2f46d_5 e :=
  matched_iff check_3becb9c2f46d_5 e
example : tests check_3becb9c2f46d_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第五条（节选）　县级以上人民政府水行政主管部门主管本行政区域内的城乡供水工作。
分工和明示地域核对
-/
def check_f50b929bac03_5 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "", .inCharge, (some "本行政区域内的"), "城乡供水工作"⟩
theorem rule_f50b929bac03_5 (e : Evidence) :
    review check_f50b929bac03_5 e = .matched ↔ confirmed check_f50b929bac03_5 e :=
  matched_iff check_f50b929bac03_5 e
example : tests check_f50b929bac03_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第五条（节选）　省大数据管理机构负责组织实施大数据开发应用总体规划，
分工和事项分别核对
-/
def check_9693e8ff41f2_5 : Rule :=
  ⟨"省大数据管理机构", "", .responsible, none, "组织实施大数据开发应用总体规划"⟩
theorem rule_9693e8ff41f2_5 (e : Evidence) :
    review check_9693e8ff41f2_5 e = .matched ↔ confirmed check_9693e8ff41f2_5 e :=
  matched_iff check_9693e8ff41f2_5 e
example : tests check_9693e8ff41f2_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第十条（节选）　村民委员会承担拟订和修改村民自治章程、村规民约草案的具体工作，
分工和事项分别核对
-/
def check_c0a2890281fb_10 : Rule :=
  ⟨"村民委员会", "", .undertake, none, "拟订和修改村民自治章程、村规民约草案的具体工作"⟩
theorem rule_c0a2890281fb_10 (e : Evidence) :
    review check_c0a2890281fb_10 e = .matched ↔ confirmed check_c0a2890281fb_10 e :=
  matched_iff check_c0a2890281fb_10 e
example : tests check_c0a2890281fb_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第二十一条（节选）　审计机关对本级人民政府财政部门具体组织本级预算执行的情况和决算草案，
分工和事项分别核对
-/
def check_c1ad6430e66b_21 : Rule :=
  ⟨"审计机关对本级人民政府财政部门", "具体", .organize, none, "本级预算执行的情况和决算草案"⟩
theorem rule_c1ad6430e66b_21 (e : Evidence) :
    review check_c1ad6430e66b_21 e = .matched ↔ confirmed check_c1ad6430e66b_21 e :=
  matched_iff check_c1ad6430e66b_21 e
example : tests check_c1ad6430e66b_21 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《海南省散居少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e2873750
原文节选
第三条（节选）　县级以上人民政府民族工作部门主管本行政区域内的散居少数民族事务，
分工和明示地域核对
-/
def check_3922394558f4_3 : Rule :=
  ⟨"县级以上人民政府民族工作部门", "", .inCharge, (some "本行政区域内的"), "散居少数民族事务"⟩
theorem rule_3922394558f4_3 (e : Evidence) :
    review check_3922394558f4_3 e = .matched ↔ confirmed check_3922394558f4_3 e :=
  matched_iff check_3922394558f4_3 e
example : tests check_3922394558f4_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第五条（节选）　县级以上精神文明建设指导委员会的办事机构具体负责本行政区域内文明行为促进工作的规划指导、任务协调、考核测评和督导检查。
分工和明示地域核对
-/
def check_d75aef215379_5 : Rule :=
  ⟨"县级以上精神文明建设指导委员会的办事机构", "具体", .responsible, (some "本行政区域内"), "文明行为促进工作的规划指导、任务协调、考核测评和督导检查"⟩
theorem rule_d75aef215379_5 (e : Evidence) :
    review check_d75aef215379_5 e = .matched ↔ confirmed check_d75aef215379_5 e :=
  matched_iff check_d75aef215379_5 e
example : tests check_d75aef215379_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第二条（节选）　各级人民政府负责本行政区域内的文物保护工作，
分工和明示地域核对
-/
def check_de2f62edfbfe_2 : Rule :=
  ⟨"各级人民政府", "", .responsible, (some "本行政区域内的"), "文物保护工作"⟩
theorem rule_de2f62edfbfe_2 (e : Evidence) :
    review check_de2f62edfbfe_2 e = .matched ↔ confirmed check_de2f62edfbfe_2 e :=
  matched_iff check_de2f62edfbfe_2 e
example : tests check_de2f62edfbfe_2 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第十七条（节选）　教育部门负责加强学生的思想品德教育和法制教育，
分工和事项分别核对
-/
def check_87004d71769d_17 : Rule :=
  ⟨"教育部门", "", .responsible, none, "加强学生的思想品德教育和法制教育"⟩
theorem rule_87004d71769d_17 (e : Evidence) :
    review check_87004d71769d_17 e = .matched ↔ confirmed check_87004d71769d_17 e :=
  matched_iff check_87004d71769d_17 e
example : tests check_87004d71769d_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第二十二条（节选）　民政部门负责加强基层政权和群众自治组织的建设，
分工和事项分别核对
-/
def check_87004d71769d_22 : Rule :=
  ⟨"民政部门", "", .responsible, none, "加强基层政权和群众自治组织的建设"⟩
theorem rule_87004d71769d_22 (e : Evidence) :
    review check_87004d71769d_22 e = .matched ↔ confirmed check_87004d71769d_22 e :=
  matched_iff check_87004d71769d_22 e
example : tests check_87004d71769d_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第十八条（节选）　海事管理机构依法负责船舶污染物送交和通过船舶接收、转运船舶污染物的监督管理。
分工和事项分别核对
-/
def check_3ea86ae5dc84_18 : Rule :=
  ⟨"海事管理机构", "依法", .responsible, none, "船舶污染物送交和通过船舶接收、转运船舶污染物的监督管理"⟩
theorem rule_3ea86ae5dc84_18 (e : Evidence) :
    review check_3ea86ae5dc84_18 e = .matched ↔ confirmed check_3ea86ae5dc84_18 e :=
  matched_iff check_3ea86ae5dc84_18 e
example : tests check_3ea86ae5dc84_18 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第七条（节选）　县级以上人民政府工业和信息化部门主管本行政区域内的节能监督管理工作。
分工和明示地域核对
-/
def check_2eb23fab9946_7 : Rule :=
  ⟨"县级以上人民政府工业和信息化部门", "", .inCharge, (some "本行政区域内的"), "节能监督管理工作"⟩
theorem rule_2eb23fab9946_7 (e : Evidence) :
    review check_2eb23fab9946_7 e = .matched ↔ confirmed check_2eb23fab9946_7 e :=
  matched_iff check_2eb23fab9946_7 e
example : tests check_2eb23fab9946_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《海南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f882b2f2a2b
原文节选
第三条（节选）　教育主管部门负责预防中小学生溺水工作联动机制日常工作，
分工和事项分别核对
-/
def check_9eab14b58129_3 : Rule :=
  ⟨"教育主管部门", "", .responsible, none, "预防中小学生溺水工作联动机制日常工作"⟩
theorem rule_9eab14b58129_3 (e : Evidence) :
    review check_9eab14b58129_3 e = .matched ↔ confirmed check_9eab14b58129_3 e :=
  matched_iff check_9eab14b58129_3 e
example : tests check_9eab14b58129_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
