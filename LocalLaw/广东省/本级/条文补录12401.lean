import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第十六条（节选）　监督抽查工作由省人民政府技术监督管理部门组织、协调。
明列经办方与办理记录
-/
def check_8eac5d407c67_16 : Rule :=
  ⟨"监督抽查工作", "省人民政府技术监督管理部门", .listed, "组织、协调"⟩
theorem rule_8eac5d407c67_16 (e : Evidence) :
    recorded check_8eac5d407c67_16 e = true ↔ e.inScope check_8eac5d407c67_16.context = true ∧
      e.sameMatter = true ∧ required check_8eac5d407c67_16 e :=
  recorded_iff check_8eac5d407c67_16 e
example : tests check_8eac5d407c67_16 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第四十三条（节选）　宣誓仪式由主席团或者省人民代表大会常务委员会组织。
备选经办方的同案记录
-/
def check_716516e12e56_43 : Rule :=
  ⟨"宣誓仪式", "主席团", .either "省人民代表大会常务委员会", "组织"⟩
theorem rule_716516e12e56_43 (e : Evidence) :
    recorded check_716516e12e56_43 e = true ↔ e.inScope check_716516e12e56_43.context = true ∧
      e.sameMatter = true ∧ required check_716516e12e56_43 e :=
  recorded_iff check_716516e12e56_43 e
example : tests check_716516e12e56_43 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第六十二条（节选）　因特殊情况不能使用表决器表决的，由主席团确定采用举手方式或者其他方式。
明列经办方与办理记录
-/
def check_716516e12e56_62 : Rule :=
  ⟨"因特殊情况不能使用表决器表决的，", "主席团", .listed, "确定采用举手方式或者其他方式"⟩
theorem rule_716516e12e56_62 (e : Evidence) :
    recorded check_716516e12e56_62 e = true ↔ e.inScope check_716516e12e56_62.context = true ∧
      e.sameMatter = true ∧ required check_716516e12e56_62 e :=
  recorded_iff check_716516e12e56_62 e
example : tests check_716516e12e56_62 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第六十三条（节选）　省人民代表大会选举产生的省人民代表大会常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，本省出席全国人民代表大会的代表，通过的省人民代表大会专门委员会成员，由主席团发布省人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_716516e12e56_63 : Rule :=
  ⟨"省人民代表大会选举产生的省人民代表大会常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，本省出席全国人民代表大会的代表，通过的省人民代表大会专门委员会成员，", "主席团", .listed, "发布省人民代表大会公告予以公布"⟩
theorem rule_716516e12e56_63 (e : Evidence) :
    recorded check_716516e12e56_63 e = true ↔ e.inScope check_716516e12e56_63.context = true ∧
      e.sameMatter = true ∧ required check_716516e12e56_63 e :=
  recorded_iff check_716516e12e56_63 e
example : tests check_716516e12e56_63 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第九十二条（节选）　省人民代表大会常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
明列经办方与办理记录
-/
def check_a9ef6a47ad76_92 : Rule :=
  ⟨"省人民代表大会常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当研究拟订地方性法规解释草案，", "主任会议", .listed, "决定列入常务委员会会议议程"⟩
theorem rule_a9ef6a47ad76_92 (e : Evidence) :
    recorded check_a9ef6a47ad76_92 e = true ↔ e.inScope check_a9ef6a47ad76_92.context = true ∧
      e.sameMatter = true ∧ required check_a9ef6a47ad76_92 e :=
  recorded_iff check_a9ef6a47ad76_92 e
example : tests check_a9ef6a47ad76_92 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第八条（节选）　工伤保险费由税务部门征收。
明列经办方与办理记录
-/
def check_bc79c915c2e6_8 : Rule :=
  ⟨"工伤保险费", "税务部门", .listed, "征收"⟩
theorem rule_bc79c915c2e6_8 (e : Evidence) :
    recorded check_bc79c915c2e6_8 e = true ↔ e.inScope check_bc79c915c2e6_8.context = true ∧
      e.sameMatter = true ∧ required check_bc79c915c2e6_8 e :=
  recorded_iff check_bc79c915c2e6_8 e
example : tests check_bc79c915c2e6_8 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第十八条（节选）　省、地级以上市人民政府设立劳动能力鉴定委员会，由社会保险行政部门、卫生行政部门、工会组织、社会保险经办机构以及用人单位代表组成。
明列经办方与办理记录
-/
def check_bc79c915c2e6_18 : Rule :=
  ⟨"省、地级以上市人民政府设立劳动能力鉴定委员会，", "社会保险行政部门、卫生行政部门、工会", .listed, "组织、社会保险经办机构以及用人单位代表组成"⟩
theorem rule_bc79c915c2e6_18 (e : Evidence) :
    recorded check_bc79c915c2e6_18 e = true ↔ e.inScope check_bc79c915c2e6_18.context = true ∧
      e.sameMatter = true ∧ required check_bc79c915c2e6_18 e :=
  recorded_iff check_bc79c915c2e6_18 e
example : tests check_bc79c915c2e6_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第五十五条（节选）　用人单位按照规定补缴应当缴纳的工伤保险费和滞纳金后，由工伤保险基金和用人单位按照本条例的规定支付新发生的费用。
明列经办方与办理记录
-/
def check_bc79c915c2e6_55 : Rule :=
  ⟨"用人单位按照规定补缴应当缴纳的工伤保险费和滞纳金后，", "工伤保险基金和用人单位", .listed, "按照本条例的规定支付新发生的费用"⟩
theorem rule_bc79c915c2e6_55 (e : Evidence) :
    recorded check_bc79c915c2e6_55 e = true ↔ e.inScope check_bc79c915c2e6_55.context = true ∧
      e.sameMatter = true ∧ required check_bc79c915c2e6_55 e :=
  recorded_iff check_bc79c915c2e6_55 e
example : tests check_bc79c915c2e6_55 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第三十条（节选）　建设工程质量保修由建设单位或者产权所有人通知原施工单位。
备选经办方的同案记录
-/
def check_fd2496bc8ea2_30 : Rule :=
  ⟨"建设工程质量保修", "建设单位", .either "产权所有人", "通知原施工单位"⟩
theorem rule_fd2496bc8ea2_30 (e : Evidence) :
    recorded check_fd2496bc8ea2_30 e = true ↔ e.inScope check_fd2496bc8ea2_30.context = true ∧
      e.sameMatter = true ∧ required check_fd2496bc8ea2_30 e :=
  recorded_iff check_fd2496bc8ea2_30 e
example : tests check_fd2496bc8ea2_30 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第八十九条（节选）　有关部门、单位及其工作人员违反本条例规定，存在滥用职权、玩忽职守、徇私舞弊行为的，由有关机关按照相关法律法规对直接负责的主管人员和其他直接责任人员依法给予处分。
明列经办方与办理记录
-/
def check_85cd4dd0c58e_89 : Rule :=
  ⟨"有关部门、单位及其工作人员违反本条例规定，存在滥用职权、玩忽职守、徇私舞弊行为的，", "有关机关", .listed, "按照相关法律法规对直接负责的主管人员和其他直接责任人员依法给予处分"⟩
theorem rule_85cd4dd0c58e_89 (e : Evidence) :
    recorded check_85cd4dd0c58e_89 e = true ↔ e.inScope check_85cd4dd0c58e_89.context = true ∧
      e.sameMatter = true ∧ required check_85cd4dd0c58e_89 e :=
  recorded_iff check_85cd4dd0c58e_89 e
example : tests check_85cd4dd0c58e_89 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
