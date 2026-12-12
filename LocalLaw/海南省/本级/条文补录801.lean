import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《海南省乡村振兴促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7e0846432937
原文节选
第二条（节选）　县级以上人民政府农业农村主管部门负责本行政区域乡村振兴工作的统筹协调、指导和监督检查。
直接负责事项
-/
def check_06db1280a219_2 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域乡村振兴工作的统筹协调、指导和监督检查"⟩
theorem rule_06db1280a219_2 (x : Record) :
    assess check_06db1280a219_2 x = .missing ↔
      x.inScope check_06db1280a219_2.office check_06db1280a219_2.matter = .yes ∧
      allocation check_06db1280a219_2 x = .yes ∧ x.performed check_06db1280a219_2.office check_06db1280a219_2.matter = .no :=
  missing_iff _ _
example : tests check_06db1280a219_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第三条（节选）　各行业主管部门负责本行业本系统的产品质量监督管理工作。
直接负责事项
-/
def check_817c99c75cae_3 : Rule := ⟨.direct, "各行业主管部门", "本行业本系统的产品质量监督管理工作"⟩
theorem rule_817c99c75cae_3 (x : Record) :
    assess check_817c99c75cae_3 x = .missing ↔
      x.inScope check_817c99c75cae_3.office check_817c99c75cae_3.matter = .yes ∧
      allocation check_817c99c75cae_3 x = .yes ∧ x.performed check_817c99c75cae_3.office check_817c99c75cae_3.matter = .no :=
  missing_iff _ _
example : tests check_817c99c75cae_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第二十八条（节选）　省人大常委会代表工作机构负责将代表建议、批评和意见办理情况报告印发省人民代表大会会议。
直接负责事项
-/
def check_a51730f02f87_28 : Rule := ⟨.direct, "省人大常委会代表工作机构", "将代表建议、批评和意见办理情况报告印发省人民代表大会会议"⟩
theorem rule_a51730f02f87_28 (x : Record) :
    assess check_a51730f02f87_28 x = .missing ↔
      x.inScope check_a51730f02f87_28.office check_a51730f02f87_28.matter = .yes ∧
      allocation check_a51730f02f87_28 x = .yes ∧ x.performed check_a51730f02f87_28.office check_a51730f02f87_28.matter = .no :=
  missing_iff _ _
example : tests check_a51730f02f87_28 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第三条（节选）　省人大常委会代表联络工作机构负责省人大常委会联系省人大代表的日常服务工作。
直接负责事项
-/
def check_fcd7e591397f_3 : Rule := ⟨.direct, "省人大常委会代表联络工作机构", "省人大常委会联系省人大代表的日常服务工作"⟩
theorem rule_fcd7e591397f_3 (x : Record) :
    assess check_fcd7e591397f_3 x = .missing ↔
      x.inScope check_fcd7e591397f_3.office check_fcd7e591397f_3.matter = .yes ∧
      allocation check_fcd7e591397f_3 x = .yes ∧ x.performed check_fcd7e591397f_3.office check_fcd7e591397f_3.matter = .no :=
  missing_iff _ _
example : tests check_fcd7e591397f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第五条（节选）　县级以上人民政府公安机关负责本行政区域内的辅警管理工作。
直接负责事项
-/
def check_1f63e24732fc_5 : Rule := ⟨.direct, "县级以上人民政府公安机关", "本行政区域内的辅警管理工作"⟩
theorem rule_1f63e24732fc_5 (x : Record) :
    assess check_1f63e24732fc_5 x = .missing ↔
      x.inScope check_1f63e24732fc_5.office check_1f63e24732fc_5.matter = .yes ∧
      allocation check_1f63e24732fc_5 x = .yes ∧ x.performed check_1f63e24732fc_5.office check_1f63e24732fc_5.matter = .no :=
  missing_iff _ _
example : tests check_1f63e24732fc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第三条（节选）　省和市、县、自治县民政部门负责养老机构的指导、监督和管理工作。
直接负责事项
-/
def check_0d894aa28dd8_3 : Rule := ⟨.direct, "省和市、县、自治县民政部门", "养老机构的指导、监督和管理工作"⟩
theorem rule_0d894aa28dd8_3 (x : Record) :
    assess check_0d894aa28dd8_3 x = .missing ↔
      x.inScope check_0d894aa28dd8_3.office check_0d894aa28dd8_3.matter = .yes ∧
      allocation check_0d894aa28dd8_3 x = .yes ∧ x.performed check_0d894aa28dd8_3.office check_0d894aa28dd8_3.matter = .no :=
  missing_iff _ _
example : tests check_0d894aa28dd8_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第五条（节选）　县级以上人民政府农业机械化主管部门负责本行政区域内的农业机械管理工作。
直接负责事项
-/
def check_3f7d5215997a_5 : Rule := ⟨.direct, "县级以上人民政府农业机械化主管部门", "本行政区域内的农业机械管理工作"⟩
theorem rule_3f7d5215997a_5 (x : Record) :
    assess check_3f7d5215997a_5 x = .missing ↔
      x.inScope check_3f7d5215997a_5.office check_3f7d5215997a_5.matter = .yes ∧
      allocation check_3f7d5215997a_5 x = .yes ∧ x.performed check_3f7d5215997a_5.office check_3f7d5215997a_5.matter = .no :=
  missing_iff _ _
example : tests check_3f7d5215997a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第十六条（节选）　市、县（区）、自治县人民政府农业农村、市场监督管理部门应当依照各自职责指导乡镇人民政府加强对农产品临时收购点、农村集贸市场的农产品质量安全监督管理。
职责分工事项
-/
def check_bd1d39290ad4_16 : Rule := ⟨.allocated, "市、县（区）、自治县人民政府农业农村、市场监督管理部门", "指导乡镇人民政府加强对农产品临时收购点、农村集贸市场的农产品质量安全监督管理"⟩
theorem rule_bd1d39290ad4_16 (x : Record) :
    assess check_bd1d39290ad4_16 x = .missing ↔
      x.inScope check_bd1d39290ad4_16.office check_bd1d39290ad4_16.matter = .yes ∧
      allocation check_bd1d39290ad4_16 x = .yes ∧ x.performed check_bd1d39290ad4_16.office check_bd1d39290ad4_16.matter = .no :=
  missing_iff _ _
example : tests check_bd1d39290ad4_16 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第三条（节选）　县级以上人民政府劳动保障行政部门负责本行政区域内的劳动保障监察工作。
直接负责事项
-/
def check_5222498be841_3 : Rule := ⟨.direct, "县级以上人民政府劳动保障行政部门", "本行政区域内的劳动保障监察工作"⟩
theorem rule_5222498be841_3 (x : Record) :
    assess check_5222498be841_3 x = .missing ↔
      x.inScope check_5222498be841_3.office check_5222498be841_3.matter = .yes ∧
      allocation check_5222498be841_3 x = .yes ∧ x.performed check_5222498be841_3.office check_5222498be841_3.matter = .no :=
  missing_iff _ _
example : tests check_5222498be841_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第十五条（节选）　受赠人的上级主管部门及侨务行政主管部门负责对华侨捐赠财产的使用、管理进行监督检查。
直接负责事项
-/
def check_cd9f468901c0_15 : Rule := ⟨.direct, "受赠人的上级主管部门及侨务行政主管部门", "对华侨捐赠财产的使用、管理进行监督检查"⟩
theorem rule_cd9f468901c0_15 (x : Record) :
    assess check_cd9f468901c0_15 x = .missing ↔
      x.inScope check_cd9f468901c0_15.office check_cd9f468901c0_15.matter = .yes ∧
      allocation check_cd9f468901c0_15 x = .yes ∧ x.performed check_cd9f468901c0_15.office check_cd9f468901c0_15.matter = .no :=
  missing_iff _ _
example : tests check_cd9f468901c0_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第四条（节选）　财政、规划、建设、环境保护、旅游、文化等部门按照各自职责，协同做好古树名木保护管理的相关工作。
职责分工事项
-/
def check_615757c8efba_4 : Rule := ⟨.allocated, "财政、规划、建设、环境保护、旅游、文化等部门", "协同做好古树名木保护管理的相关工作"⟩
theorem rule_615757c8efba_4 (x : Record) :
    assess check_615757c8efba_4 x = .missing ↔
      x.inScope check_615757c8efba_4.office check_615757c8efba_4.matter = .yes ∧
      allocation check_615757c8efba_4 x = .yes ∧ x.performed check_615757c8efba_4.office check_615757c8efba_4.matter = .no :=
  missing_iff _ _
example : tests check_615757c8efba_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第三条（节选）　水务、规划、燃气、公安、电力、电信、综合行政执法、市场监督管理等有关部门应当在各自职责范围内配合做好市政设施管理工作。
职责分工事项
-/
def check_814bb514de71_3 : Rule := ⟨.allocated, "水务、规划、燃气、公安、电力、电信、综合行政执法、市场监督管理等有关部门", "配合做好市政设施管理工作"⟩
theorem rule_814bb514de71_3 (x : Record) :
    assess check_814bb514de71_3 x = .missing ↔
      x.inScope check_814bb514de71_3.office check_814bb514de71_3.matter = .yes ∧
      allocation check_814bb514de71_3 x = .yes ∧ x.performed check_814bb514de71_3.office check_814bb514de71_3.matter = .no :=
  missing_iff _ _
example : tests check_814bb514de71_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第五条（节选）　医疗保险费征收机构负责基本医疗保险费的征缴工作。
直接负责事项
-/
def check_42f4603e0bfc_5 : Rule := ⟨.direct, "医疗保险费征收机构", "基本医疗保险费的征缴工作"⟩
theorem rule_42f4603e0bfc_5 (x : Record) :
    assess check_42f4603e0bfc_5 x = .missing ↔
      x.inScope check_42f4603e0bfc_5.office check_42f4603e0bfc_5.matter = .yes ∧
      allocation check_42f4603e0bfc_5 x = .yes ∧ x.performed check_42f4603e0bfc_5.office check_42f4603e0bfc_5.matter = .no :=
  missing_iff _ _
example : tests check_42f4603e0bfc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第四条（节选）　医疗保障经办机构负责生育保险登记、个人权益记录、生育保险待遇支付等工作。
直接负责事项
-/
def check_fb8c9920aa3f_4 : Rule := ⟨.direct, "医疗保障经办机构", "生育保险登记、个人权益记录、生育保险待遇支付等工作"⟩
theorem rule_fb8c9920aa3f_4 (x : Record) :
    assess check_fb8c9920aa3f_4 x = .missing ↔
      x.inScope check_fb8c9920aa3f_4.office check_fb8c9920aa3f_4.matter = .yes ∧
      allocation check_fb8c9920aa3f_4 x = .yes ∧ x.performed check_fb8c9920aa3f_4.office check_fb8c9920aa3f_4.matter = .no :=
  missing_iff _ _
example : tests check_fb8c9920aa3f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第四条（节选）　市、县、自治县人民政府园林绿化主管部门负责本辖区城镇规划区范围内的园林绿化工作。
直接负责事项
-/
def check_aeadc4615c3a_4 : Rule := ⟨.direct, "市、县、自治县人民政府园林绿化主管部门", "本辖区城镇规划区范围内的园林绿化工作"⟩
theorem rule_aeadc4615c3a_4 (x : Record) :
    assess check_aeadc4615c3a_4 x = .missing ↔
      x.inScope check_aeadc4615c3a_4.office check_aeadc4615c3a_4.matter = .yes ∧
      allocation check_aeadc4615c3a_4 x = .yes ∧ x.performed check_aeadc4615c3a_4.office check_aeadc4615c3a_4.matter = .no :=
  missing_iff _ _
example : tests check_aeadc4615c3a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第九条（节选）　县级以上人民政府司法行政部门负责政府有关部门和其他组织多元化解纠纷工作的组织协调和督导检查；
直接负责事项
-/
def check_efdd6ec6e3bf_9 : Rule := ⟨.direct, "县级以上人民政府司法行政部门", "政府有关部门和其他组织多元化解纠纷工作的组织协调和督导检查"⟩
theorem rule_efdd6ec6e3bf_9 (x : Record) :
    assess check_efdd6ec6e3bf_9 x = .missing ↔
      x.inScope check_efdd6ec6e3bf_9.office check_efdd6ec6e3bf_9.matter = .yes ∧
      allocation check_efdd6ec6e3bf_9 x = .yes ∧ x.performed check_efdd6ec6e3bf_9.office check_efdd6ec6e3bf_9.matter = .no :=
  missing_iff _ _
example : tests check_efdd6ec6e3bf_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第三十五条（节选）　县级以上人民政府市场监督管理主管部门负责督促餐饮服务业油烟净化设施安装和餐饮服务业经营者排放油烟、异味和废气的监督管理。
直接负责事项
-/
def check_2d7c3fc23df0_35 : Rule := ⟨.direct, "县级以上人民政府市场监督管理主管部门", "督促餐饮服务业油烟净化设施安装和餐饮服务业经营者排放油烟、异味和废气的监督管理"⟩
theorem rule_2d7c3fc23df0_35 (x : Record) :
    assess check_2d7c3fc23df0_35 x = .missing ↔
      x.inScope check_2d7c3fc23df0_35.office check_2d7c3fc23df0_35.matter = .yes ∧
      allocation check_2d7c3fc23df0_35 x = .yes ∧ x.performed check_2d7c3fc23df0_35.office check_2d7c3fc23df0_35.matter = .no :=
  missing_iff _ _
example : tests check_2d7c3fc23df0_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第三条（节选）　县级以上人民政府司法行政部门负责指导本行政区域的人民调解工作。
直接负责事项
-/
def check_78e0ec4873ab_3 : Rule := ⟨.direct, "县级以上人民政府司法行政部门", "指导本行政区域的人民调解工作"⟩
theorem rule_78e0ec4873ab_3 (x : Record) :
    assess check_78e0ec4873ab_3 x = .missing ↔
      x.inScope check_78e0ec4873ab_3.office check_78e0ec4873ab_3.matter = .yes ∧
      allocation check_78e0ec4873ab_3 x = .yes ∧ x.performed check_78e0ec4873ab_3.office check_78e0ec4873ab_3.matter = .no :=
  missing_iff _ _
example : tests check_78e0ec4873ab_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第三条（节选）　精神文明建设部门、社会工作部门和公安、司法行政、人力资源和社会保障、旅游和文化广电体育、市场监督管理、新闻出版、网信等有关部门应当按照各自职责做好家庭教育工作。
职责分工事项
-/
def check_99cf8c9b3150_3 : Rule := ⟨.allocated, "精神文明建设部门、社会工作部门和公安、司法行政、人力资源和社会保障、旅游和文化广电体育、市场监督管理、新闻出版、网信等有关部门", "做好家庭教育工作"⟩
theorem rule_99cf8c9b3150_3 (x : Record) :
    assess check_99cf8c9b3150_3 x = .missing ↔
      x.inScope check_99cf8c9b3150_3.office check_99cf8c9b3150_3.matter = .yes ∧
      allocation check_99cf8c9b3150_3 x = .yes ∧ x.performed check_99cf8c9b3150_3.office check_99cf8c9b3150_3.matter = .no :=
  missing_iff _ _
example : tests check_99cf8c9b3150_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第三条（节选）　财政、公安、民政、教育、科技、人力资源社会保障、医疗保障等有关部门在各自的职责范围内，配合卫生健康主管部门做好母婴保健工作。
职责分工事项
-/
def check_f3c812443516_3 : Rule := ⟨.allocated, "财政、公安、民政、教育、科技、人力资源社会保障、医疗保障等有关部门", "配合卫生健康主管部门做好母婴保健工作"⟩
theorem rule_f3c812443516_3 (x : Record) :
    assess check_f3c812443516_3 x = .missing ↔
      x.inScope check_f3c812443516_3.office check_f3c812443516_3.matter = .yes ∧
      allocation check_f3c812443516_3 x = .yes ∧ x.performed check_f3c812443516_3.office check_f3c812443516_3.matter = .no :=
  missing_iff _ _
example : tests check_f3c812443516_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第四条（节选）　县级以上林业、农业、国土资源、发展改革、财政、住房和城乡建设、交通运输、环境保护、旅游等有关部门按照各自职责，做好水土流失预防和治理工作。
职责分工事项
-/
def check_1a0fea2e80a9_4 : Rule := ⟨.allocated, "县级以上林业、农业、国土资源、发展改革、财政、住房和城乡建设、交通运输、环境保护、旅游等有关部门", "做好水土流失预防和治理工作"⟩
theorem rule_1a0fea2e80a9_4 (x : Record) :
    assess check_1a0fea2e80a9_4 x = .missing ↔
      x.inScope check_1a0fea2e80a9_4.office check_1a0fea2e80a9_4.matter = .yes ∧
      allocation check_1a0fea2e80a9_4 x = .yes ∧ x.performed check_1a0fea2e80a9_4.office check_1a0fea2e80a9_4.matter = .no :=
  missing_iff _ _
example : tests check_1a0fea2e80a9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第三条（节选）　省人民政府自然资源和规划主管部门负责全省海域使用的监督管理。
直接负责事项
-/
def check_8cd26a304bbc_3 : Rule := ⟨.direct, "省人民政府自然资源和规划主管部门", "全省海域使用的监督管理"⟩
theorem rule_8cd26a304bbc_3 (x : Record) :
    assess check_8cd26a304bbc_3 x = .missing ↔
      x.inScope check_8cd26a304bbc_3.office check_8cd26a304bbc_3.matter = .yes ∧
      allocation check_8cd26a304bbc_3 x = .yes ∧ x.performed check_8cd26a304bbc_3.office check_8cd26a304bbc_3.matter = .no :=
  missing_iff _ _
example : tests check_8cd26a304bbc_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第二十二条（节选）　省和沿海市、县、自治县人民政府财政部门、自然资源和规划主管部门以及税务机关应当根据各自职责，对海域使用金缴纳和使用情况进行监督。
职责分工事项
-/
def check_8cd26a304bbc_22 : Rule := ⟨.allocated, "省和沿海市、县、自治县人民政府财政部门、自然资源和规划主管部门以及税务机关", "对海域使用金缴纳和使用情况进行监督"⟩
theorem rule_8cd26a304bbc_22 (x : Record) :
    assess check_8cd26a304bbc_22 x = .missing ↔
      x.inScope check_8cd26a304bbc_22.office check_8cd26a304bbc_22.matter = .yes ∧
      allocation check_8cd26a304bbc_22 x = .yes ∧ x.performed check_8cd26a304bbc_22.office check_8cd26a304bbc_22.matter = .no :=
  missing_iff _ _
example : tests check_8cd26a304bbc_22 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第四条（节选）　教育行政部门负责本行政区域内职业教育工作的统筹规划、综合协调、宏观管理。
直接负责事项
-/
def check_467d15cffff0_4 : Rule := ⟨.direct, "教育行政部门", "本行政区域内职业教育工作的统筹规划、综合协调、宏观管理"⟩
theorem rule_467d15cffff0_4 (x : Record) :
    assess check_467d15cffff0_4 x = .missing ↔
      x.inScope check_467d15cffff0_4.office check_467d15cffff0_4.matter = .yes ∧
      allocation check_467d15cffff0_4 x = .yes ∧ x.performed check_467d15cffff0_4.office check_467d15cffff0_4.matter = .no :=
  missing_iff _ _
example : tests check_467d15cffff0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第四条（节选）　县级以上人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_e83476478a4d_4 : Rule := ⟨.direct, "县级以上人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_e83476478a4d_4 (x : Record) :
    assess check_e83476478a4d_4 x = .missing ↔
      x.inScope check_e83476478a4d_4.office check_e83476478a4d_4.matter = .yes ∧
      allocation check_e83476478a4d_4 x = .yes ∧ x.performed check_e83476478a4d_4.office check_e83476478a4d_4.matter = .no :=
  missing_iff _ _
example : tests check_e83476478a4d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第七条（节选）　县级以上人民政府文化主管部门负责本行政区域内少数民族文化保护与开发工作。
直接负责事项
-/
def check_a301548b3d4d_7 : Rule := ⟨.direct, "县级以上人民政府文化主管部门", "本行政区域内少数民族文化保护与开发工作"⟩
theorem rule_a301548b3d4d_7 (x : Record) :
    assess check_a301548b3d4d_7 x = .missing ↔
      x.inScope check_a301548b3d4d_7.office check_a301548b3d4d_7.matter = .yes ∧
      allocation check_a301548b3d4d_7 x = .yes ∧ x.performed check_a301548b3d4d_7.office check_a301548b3d4d_7.matter = .no :=
  missing_iff _ _
example : tests check_a301548b3d4d_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第十二条（节选）　卫生部门负责征兵体格检查工作。
直接负责事项
-/
def check_01ae8465a5f7_12 : Rule := ⟨.direct, "卫生部门", "征兵体格检查工作"⟩
theorem rule_01ae8465a5f7_12 (x : Record) :
    assess check_01ae8465a5f7_12 x = .missing ↔
      x.inScope check_01ae8465a5f7_12.office check_01ae8465a5f7_12.matter = .yes ∧
      allocation check_01ae8465a5f7_12 x = .yes ∧ x.performed check_01ae8465a5f7_12.office check_01ae8465a5f7_12.matter = .no :=
  missing_iff _ _
example : tests check_01ae8465a5f7_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第三条（节选）　县级以上人民政府发展改革、自然资源和规划、财政、公安、民族事务、住房城乡建设等相关部门应当在各自的职责范围内负责有关的文物保护工作。
职责分工事项
-/
def check_de2f62edfbfe_3 : Rule := ⟨.allocated, "县级以上人民政府发展改革、自然资源和规划、财政、公安、民族事务、住房城乡建设等相关部门", "负责有关的文物保护工作"⟩
theorem rule_de2f62edfbfe_3 (x : Record) :
    assess check_de2f62edfbfe_3 x = .missing ↔
      x.inScope check_de2f62edfbfe_3.office check_de2f62edfbfe_3.matter = .yes ∧
      allocation check_de2f62edfbfe_3 x = .yes ∧ x.performed check_de2f62edfbfe_3.office check_de2f62edfbfe_3.matter = .no :=
  missing_iff _ _
example : tests check_de2f62edfbfe_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第四条（节选）　县级以上人民政府生态环境主管部门负责对本行政区域内机动车排气污染防治工作实施统一监督管理。
直接负责事项
-/
def check_020c32d3a2f5_4 : Rule := ⟨.direct, "县级以上人民政府生态环境主管部门", "对本行政区域内机动车排气污染防治工作实施统一监督管理"⟩
theorem rule_020c32d3a2f5_4 (x : Record) :
    assess check_020c32d3a2f5_4 x = .missing ↔
      x.inScope check_020c32d3a2f5_4.office check_020c32d3a2f5_4.matter = .yes ∧
      allocation check_020c32d3a2f5_4 x = .yes ∧ x.performed check_020c32d3a2f5_4.office check_020c32d3a2f5_4.matter = .no :=
  missing_iff _ _
example : tests check_020c32d3a2f5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第四条（节选）　省人民政府城乡规划主管部门负责全省查处违反城乡规划管理的违法建筑工作。
直接负责事项
-/
def check_6d3e15d1f6f2_4 : Rule := ⟨.direct, "省人民政府城乡规划主管部门", "全省查处违反城乡规划管理的违法建筑工作"⟩
theorem rule_6d3e15d1f6f2_4 (x : Record) :
    assess check_6d3e15d1f6f2_4 x = .missing ↔
      x.inScope check_6d3e15d1f6f2_4.office check_6d3e15d1f6f2_4.matter = .yes ∧
      allocation check_6d3e15d1f6f2_4 x = .yes ∧ x.performed check_6d3e15d1f6f2_4.office check_6d3e15d1f6f2_4.matter = .no :=
  missing_iff _ _
example : tests check_6d3e15d1f6f2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第四条（节选）　其他有关行政主管部门按照各自的职责，协同做好永久基本农田的保护管理工作。
职责分工事项
-/
def check_64607af8c7d6_4 : Rule := ⟨.allocated, "其他有关行政主管部门", "协同做好永久基本农田的保护管理工作"⟩
theorem rule_64607af8c7d6_4 (x : Record) :
    assess check_64607af8c7d6_4 x = .missing ↔
      x.inScope check_64607af8c7d6_4.office check_64607af8c7d6_4.matter = .yes ∧
      allocation check_64607af8c7d6_4 x = .yes ∧ x.performed check_64607af8c7d6_4.office check_64607af8c7d6_4.matter = .no :=
  missing_iff _ _
example : tests check_64607af8c7d6_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第七条（节选）　其他有关部门按照各自职责，协助做好沿海防护林的建设、管理和保护工作。
职责分工事项
-/
def check_8e65e8c1b75f_7 : Rule := ⟨.allocated, "其他有关部门", "协助做好沿海防护林的建设、管理和保护工作"⟩
theorem rule_8e65e8c1b75f_7 (x : Record) :
    assess check_8e65e8c1b75f_7 x = .missing ↔
      x.inScope check_8e65e8c1b75f_7.office check_8e65e8c1b75f_7.matter = .yes ∧
      allocation check_8e65e8c1b75f_7 x = .yes ∧ x.performed check_8e65e8c1b75f_7.office check_8e65e8c1b75f_7.matter = .no :=
  missing_iff _ _
example : tests check_8e65e8c1b75f_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第三条（节选）　省测绘地理信息主管部门负责全省测绘地理信息工作的统一监督管理。
直接负责事项
-/
def check_259d9aa9d1dc_3 : Rule := ⟨.direct, "省测绘地理信息主管部门", "全省测绘地理信息工作的统一监督管理"⟩
theorem rule_259d9aa9d1dc_3 (x : Record) :
    assess check_259d9aa9d1dc_3 x = .missing ↔
      x.inScope check_259d9aa9d1dc_3.office check_259d9aa9d1dc_3.matter = .yes ∧
      allocation check_259d9aa9d1dc_3 x = .yes ∧ x.performed check_259d9aa9d1dc_3.office check_259d9aa9d1dc_3.matter = .no :=
  missing_iff _ _
example : tests check_259d9aa9d1dc_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文节选
第三条（节选）　县级以上人民政府林业主管部门负责湿地资源及其开发利用的监督管理、湿地相关标准拟定和湿地生态保护修复工作。
直接负责事项
-/
def check_5ff4e28f3b90_3 : Rule := ⟨.direct, "县级以上人民政府林业主管部门", "湿地资源及其开发利用的监督管理、湿地相关标准拟定和湿地生态保护修复工作"⟩
theorem rule_5ff4e28f3b90_3 (x : Record) :
    assess check_5ff4e28f3b90_3 x = .missing ↔
      x.inScope check_5ff4e28f3b90_3.office check_5ff4e28f3b90_3.matter = .yes ∧
      allocation check_5ff4e28f3b90_3 x = .yes ∧ x.performed check_5ff4e28f3b90_3.office check_5ff4e28f3b90_3.matter = .no :=
  missing_iff _ _
example : tests check_5ff4e28f3b90_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第三条（节选）　省和市、县、自治县人民政府海洋主管部门负责本行政区域内珊瑚礁的保护工作；
直接负责事项
-/
def check_d6b24cae87af_3 : Rule := ⟨.direct, "省和市、县、自治县人民政府海洋主管部门", "本行政区域内珊瑚礁的保护工作"⟩
theorem rule_d6b24cae87af_3 (x : Record) :
    assess check_d6b24cae87af_3 x = .missing ↔
      x.inScope check_d6b24cae87af_3.office check_d6b24cae87af_3.matter = .yes ∧
      allocation check_d6b24cae87af_3 x = .yes ∧ x.performed check_d6b24cae87af_3.office check_d6b24cae87af_3.matter = .no :=
  missing_iff _ _
example : tests check_d6b24cae87af_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第六条（节选）　省人民政府负责组织本省生态保护红线的划定和调整工作。
直接负责事项
-/
def check_5b94af03ea2b_6 : Rule := ⟨.direct, "省人民政府", "组织本省生态保护红线的划定和调整工作"⟩
theorem rule_5b94af03ea2b_6 (x : Record) :
    assess check_5b94af03ea2b_6 x = .missing ↔
      x.inScope check_5b94af03ea2b_6.office check_5b94af03ea2b_6.matter = .yes ∧
      allocation check_5b94af03ea2b_6 x = .yes ∧ x.performed check_5b94af03ea2b_6.office check_5b94af03ea2b_6.matter = .no :=
  missing_iff _ _
example : tests check_5b94af03ea2b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第三条（节选）　县级以上人民政府发展和改革、财政、自然资源和规划、生态环境、农业农村、水务、林业等主管部门在各自职责范围内负责生态保护补偿工作。
职责分工事项
-/
def check_edc8d98f497f_3 : Rule := ⟨.allocated, "县级以上人民政府发展和改革、财政、自然资源和规划、生态环境、农业农村、水务、林业等主管部门", "负责生态保护补偿工作"⟩
theorem rule_edc8d98f497f_3 (x : Record) :
    assess check_edc8d98f497f_3 x = .missing ↔
      x.inScope check_edc8d98f497f_3.office check_edc8d98f497f_3.matter = .yes ∧
      allocation check_edc8d98f497f_3 x = .yes ∧ x.performed check_edc8d98f497f_3.office check_edc8d98f497f_3.matter = .no :=
  missing_iff _ _
example : tests check_edc8d98f497f_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第四条（节选）　省电信管理机构负责本省行政区域内电信设施建设与保护的组织协调、监督管理工作。
直接负责事项
-/
def check_9cae984094d0_4 : Rule := ⟨.direct, "省电信管理机构", "本省行政区域内电信设施建设与保护的组织协调、监督管理工作"⟩
theorem rule_9cae984094d0_4 (x : Record) :
    assess check_9cae984094d0_4 x = .missing ↔
      x.inScope check_9cae984094d0_4.office check_9cae984094d0_4.matter = .yes ∧
      allocation check_9cae984094d0_4 x = .yes ∧ x.performed check_9cae984094d0_4.office check_9cae984094d0_4.matter = .no :=
  missing_iff _ _
example : tests check_9cae984094d0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第五条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内矿产资源勘查、开采和保护的监督管理工作。
直接负责事项
-/
def check_06c0be1e6aae_5 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本行政区域内矿产资源勘查、开采和保护的监督管理工作"⟩
theorem rule_06c0be1e6aae_5 (x : Record) :
    assess check_06c0be1e6aae_5 x = .missing ↔
      x.inScope check_06c0be1e6aae_5.office check_06c0be1e6aae_5.matter = .yes ∧
      allocation check_06c0be1e6aae_5 x = .yes ∧ x.performed check_06c0be1e6aae_5.office check_06c0be1e6aae_5.matter = .no :=
  missing_iff _ _
example : tests check_06c0be1e6aae_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第二十八条（节选）　省人民政府自然资源主管部门负责本行政区域内地质资料汇交、保管、利用的监督管理。
直接负责事项
-/
def check_06c0be1e6aae_28 : Rule := ⟨.direct, "省人民政府自然资源主管部门", "本行政区域内地质资料汇交、保管、利用的监督管理"⟩
theorem rule_06c0be1e6aae_28 (x : Record) :
    assess check_06c0be1e6aae_28 x = .missing ↔
      x.inScope check_06c0be1e6aae_28.office check_06c0be1e6aae_28.matter = .yes ∧
      allocation check_06c0be1e6aae_28 x = .yes ∧ x.performed check_06c0be1e6aae_28.office check_06c0be1e6aae_28.matter = .no :=
  missing_iff _ _
example : tests check_06c0be1e6aae_28 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第四条（节选）　县级以上人民政府财政部门负责税收保障的具体协调工作。
直接负责事项
-/
def check_4aad6caace83_4 : Rule := ⟨.direct, "县级以上人民政府财政部门", "税收保障的具体协调工作"⟩
theorem rule_4aad6caace83_4 (x : Record) :
    assess check_4aad6caace83_4 x = .missing ↔
      x.inScope check_4aad6caace83_4.office check_4aad6caace83_4.matter = .yes ∧
      allocation check_4aad6caace83_4 x = .yes ∧ x.performed check_4aad6caace83_4.office check_4aad6caace83_4.matter = .no :=
  missing_iff _ _
example : tests check_4aad6caace83_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第三条（节选）　发展和改革、财政、自然资源和规划、生态环境、住房和城乡建设、农业农村、水务、交通运输、旅游文化、公安等部门按照各自的职责，共同做好红树林资源的保护管理工作。
职责分工事项
-/
def check_81c924884f23_3 : Rule := ⟨.allocated, "发展和改革、财政、自然资源和规划、生态环境、住房和城乡建设、农业农村、水务、交通运输、旅游文化、公安等部门", "共同做好红树林资源的保护管理工作"⟩
theorem rule_81c924884f23_3 (x : Record) :
    assess check_81c924884f23_3 x = .missing ↔
      x.inScope check_81c924884f23_3.office check_81c924884f23_3.matter = .yes ∧
      allocation check_81c924884f23_3 x = .yes ∧ x.performed check_81c924884f23_3.office check_81c924884f23_3.matter = .no :=
  missing_iff _ _
example : tests check_81c924884f23_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文节选
第三条（节选）　市、县、自治县综合行政执法工作联席会议办公室负责本行政区域综合行政执法的统筹协调、规范指导等工作。
直接负责事项
-/
def check_bd65ed9b2f8e_3 : Rule := ⟨.direct, "市、县、自治县综合行政执法工作联席会议办公室", "本行政区域综合行政执法的统筹协调、规范指导等工作"⟩
theorem rule_bd65ed9b2f8e_3 (x : Record) :
    assess check_bd65ed9b2f8e_3 x = .missing ↔
      x.inScope check_bd65ed9b2f8e_3.office check_bd65ed9b2f8e_3.matter = .yes ∧
      allocation check_bd65ed9b2f8e_3 x = .yes ∧ x.performed check_bd65ed9b2f8e_3.office check_bd65ed9b2f8e_3.matter = .no :=
  missing_iff _ _
example : tests check_bd65ed9b2f8e_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第五条（节选）　县级以上人民政府住房和城乡建设主管部门负责本行政区域内绿色建筑发展和相关活动的监督管理工作。
直接负责事项
-/
def check_6f95e019e52d_5 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "本行政区域内绿色建筑发展和相关活动的监督管理工作"⟩
theorem rule_6f95e019e52d_5 (x : Record) :
    assess check_6f95e019e52d_5 x = .missing ↔
      x.inScope check_6f95e019e52d_5.office check_6f95e019e52d_5.matter = .yes ∧
      allocation check_6f95e019e52d_5 x = .yes ∧ x.performed check_6f95e019e52d_5.office check_6f95e019e52d_5.matter = .no :=
  missing_iff _ _
example : tests check_6f95e019e52d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第六条（节选）　县级以上人民政府林业、海洋、渔业等有关主管部门在各自的职责范围内，主管有关的自然保护区。
职责分工事项
-/
def check_91fccf5c65b4_6 : Rule := ⟨.allocated, "县级以上人民政府林业、海洋、渔业等有关主管部门", "主管有关的自然保护区"⟩
theorem rule_91fccf5c65b4_6 (x : Record) :
    assess check_91fccf5c65b4_6 x = .missing ↔
      x.inScope check_91fccf5c65b4_6.office check_91fccf5c65b4_6.matter = .yes ∧
      allocation check_91fccf5c65b4_6 x = .yes ∧ x.performed check_91fccf5c65b4_6.office check_91fccf5c65b4_6.matter = .no :=
  missing_iff _ _
example : tests check_91fccf5c65b4_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第二条（节选）　省邮政管理部门负责本省行政区域内的邮政普遍服务和邮政市场的监督管理工作。
直接负责事项
-/
def check_54f7ec134c97_2 : Rule := ⟨.direct, "省邮政管理部门", "本省行政区域内的邮政普遍服务和邮政市场的监督管理工作"⟩
theorem rule_54f7ec134c97_2 (x : Record) :
    assess check_54f7ec134c97_2 x = .missing ↔
      x.inScope check_54f7ec134c97_2.office check_54f7ec134c97_2.matter = .yes ∧
      allocation check_54f7ec134c97_2 x = .yes ∧ x.performed check_54f7ec134c97_2.office check_54f7ec134c97_2.matter = .no :=
  missing_iff _ _
example : tests check_54f7ec134c97_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省防震减灾规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189950f105c1ce5
原文节选
第十三条（节选）　县级以上人民政府地震工作主管部门负责本行政区域内区域性地震安全性评价和场地地震安全性评价的监督管理工作。
直接负责事项
-/
def check_eb04e487786f_13 : Rule := ⟨.direct, "县级以上人民政府地震工作主管部门", "本行政区域内区域性地震安全性评价和场地地震安全性评价的监督管理工作"⟩
theorem rule_eb04e487786f_13 (x : Record) :
    assess check_eb04e487786f_13 x = .missing ↔
      x.inScope check_eb04e487786f_13.office check_eb04e487786f_13.matter = .yes ∧
      allocation check_eb04e487786f_13 x = .yes ∧ x.performed check_eb04e487786f_13.office check_eb04e487786f_13.matter = .no :=
  missing_iff _ _
example : tests check_eb04e487786f_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省非物质文化遗产规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a482b7ce3455
原文节选
第四条（节选）　县级以上人民政府旅游和文化主管部门负责本行政区域内非物质文化遗产的保护工作。
直接负责事项
-/
def check_bd265aa28a01_4 : Rule := ⟨.direct, "县级以上人民政府旅游和文化主管部门", "本行政区域内非物质文化遗产的保护工作"⟩
theorem rule_bd265aa28a01_4 (x : Record) :
    assess check_bd265aa28a01_4 x = .missing ↔
      x.inScope check_bd265aa28a01_4.office check_bd265aa28a01_4.matter = .yes ∧
      allocation check_bd265aa28a01_4 x = .yes ∧ x.performed check_bd265aa28a01_4.office check_bd265aa28a01_4.matter = .no :=
  missing_iff _ _
example : tests check_bd265aa28a01_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第三条（节选）　海南海事管理机构负责海南自由贸易港国际船舶检验、安全监督、污染防治和船员权益保障等服务管理工作。
直接负责事项
-/
def check_b4a055744cc3_3 : Rule := ⟨.direct, "海南海事管理机构", "海南自由贸易港国际船舶检验、安全监督、污染防治和船员权益保障等服务管理工作"⟩
theorem rule_b4a055744cc3_3 (x : Record) :
    assess check_b4a055744cc3_3 x = .missing ↔
      x.inScope check_b4a055744cc3_3.office check_b4a055744cc3_3.matter = .yes ∧
      allocation check_b4a055744cc3_3 x = .yes ∧ x.performed check_b4a055744cc3_3.office check_b4a055744cc3_3.matter = .no :=
  missing_iff _ _
example : tests check_b4a055744cc3_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
