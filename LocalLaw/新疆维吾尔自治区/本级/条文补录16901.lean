import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第三十二条（节选）　禁止实施下列涉及村道的行为：（一）在村道上非法设卡、收费；（二）擅自占用、挖掘村道；
按共同前提逐项核对前两项归属
-/
def check_2cee74f49287_32 : Rule :=
  ⟨"禁止实施下列涉及村道的行为", .member, "在村道上非法设卡、收费", "擅自占用、挖掘村道"⟩
theorem rule_2cee74f49287_32 (e : Evidence) (i : Position) :
    review check_2cee74f49287_32 e i = .listed ↔
    e.applies check_2cee74f49287_32 i (words check_2cee74f49287_32 i) = .yes ∧
    e.fact check_2cee74f49287_32 i (words check_2cee74f49287_32 i) = .yes :=
  positive_iff check_2cee74f49287_32 e i
example : tests check_2cee74f49287_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第二十三条（节选）　除下列活动外，卡山自然保护区核心保护区内禁止人为活动：（一）为保护卡山自然保护区开展的调查监测、生态修复、管护巡护等活动，科研观测、基础测绘、文物和其他文化遗产保护、防灾减灾、应急救援活动，以及国家机关依法履行执法职责确需开展的活动；（二）原有居民必要的生产生活活动，以及确需保留、无法避让的已有重要基础设施的运行、维护、改造；
按共同前提逐项核对前两项归属
-/
def check_0741402ce39f_23 : Rule :=
  ⟨"除下列活动外，卡山自然保护区核心保护区内禁止人为活动", .member, "为保护卡山自然保护区开展的调查监测、生态修复、管护巡护等活动，科研观测、基础测绘、文物和其他文化遗产保护、防灾减灾、应急救援活动，以及国家机关依法履行执法职责确需开展的活动", "原有居民必要的生产生活活动，以及确需保留、无法避让的已有重要基础设施的运行、维护、改造"⟩
theorem rule_0741402ce39f_23 (e : Evidence) (i : Position) :
    review check_0741402ce39f_23 e i = .listed ↔
    e.applies check_0741402ce39f_23 i (words check_0741402ce39f_23 i) = .yes ∧
    e.fact check_0741402ce39f_23 i (words check_0741402ce39f_23 i) = .yes :=
  positive_iff check_0741402ce39f_23 e i
example : tests check_0741402ce39f_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第三十六条（节选）　生活垃圾处理单位应当遵守下列规定：（一）按照国家相关标准规范接收、处理生活垃圾，及时处置处理过程中产生的废水、废气、废渣等；（二）配备符合要求的生活垃圾分类处理设施、设备，保持正常运转；
按共同前提逐项核对前两项归属
-/
def check_75d4392dc205_36 : Rule :=
  ⟨"生活垃圾处理单位应当遵守下列规定", .member, "按照国家相关标准规范接收、处理生活垃圾，及时处置处理过程中产生的废水、废气、废渣等", "配备符合要求的生活垃圾分类处理设施、设备，保持正常运转"⟩
theorem rule_75d4392dc205_36 (e : Evidence) (i : Position) :
    review check_75d4392dc205_36 e i = .listed ↔
    e.applies check_75d4392dc205_36 i (words check_75d4392dc205_36 i) = .yes ∧
    e.fact check_75d4392dc205_36 i (words check_75d4392dc205_36 i) = .yes :=
  positive_iff check_75d4392dc205_36 e i
example : tests check_75d4392dc205_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第二十二条（节选）　农产品批发市场、农贸市场、定点屠宰场、农产品专卖店或者销售农产品的超市等农产品经营单位，应当遵守下列规定：（一）建立农产品质量安全管理制度，配备质量安全管理人员；（二）运输、储存需冷藏保鲜的农产品，配置相应的冷藏设施；
按共同前提逐项核对前两项归属
-/
def check_45f2a7fda67e_22 : Rule :=
  ⟨"农产品批发市场、农贸市场、定点屠宰场、农产品专卖店或者销售农产品的超市等农产品经营单位，应当遵守下列规定", .member, "建立农产品质量安全管理制度，配备质量安全管理人员", "运输、储存需冷藏保鲜的农产品，配置相应的冷藏设施"⟩
theorem rule_45f2a7fda67e_22 (e : Evidence) (i : Position) :
    review check_45f2a7fda67e_22 e i = .listed ↔
    e.applies check_45f2a7fda67e_22 i (words check_45f2a7fda67e_22 i) = .yes ∧
    e.fact check_45f2a7fda67e_22 i (words check_45f2a7fda67e_22 i) = .yes :=
  positive_iff check_45f2a7fda67e_22 e i
example : tests check_45f2a7fda67e_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第十条（节选）　州、市（地）、县（市）人民政府（行政公署）自然资源主管部门负责组织实施下列基础测绘工作：（一）建立、维护和更新本行政区域内平面控制网、高程控制网、重力控制网和卫星大地控制网等；（二）建立、维护和更新本行政区域内的基础地理信息数据系统和地理信息公共服务平台；测制和更新本行政区域内1：2000至1：500国家基本比例尺地图、影像图和数字化产品；编制和更新本行政区域基础地理底图和基本地图集；自治区人民政府自然资源主管部门和本级人民政府确定的其他基础测绘项目。
按共同前提逐项核对前两项归属
-/
def check_4b95d4548d2d_10 : Rule :=
  ⟨"州、市（地）、县（市）人民政府（行政公署）自然资源主管部门负责组织实施下列基础测绘工作", .member, "建立、维护和更新本行政区域内平面控制网、高程控制网、重力控制网和卫星大地控制网等", "建立、维护和更新本行政区域内的基础地理信息数据系统和地理信息公共服务平台；测制和更新本行政区域内1：2000至1：500国家基本比例尺地图、影像图和数字化产品；编制和更新本行政区域基础地理底图和基本地图集；自治区人民政府自然资源主管部门和本级人民政府确定的其他基础测绘项目"⟩
theorem rule_4b95d4548d2d_10 (e : Evidence) (i : Position) :
    review check_4b95d4548d2d_10 e i = .listed ↔
    e.applies check_4b95d4548d2d_10 i (words check_4b95d4548d2d_10 i) = .yes ∧
    e.fact check_4b95d4548d2d_10 i (words check_4b95d4548d2d_10 i) = .yes :=
  positive_iff check_4b95d4548d2d_10 e i
example : tests check_4b95d4548d2d_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第六十六条（节选）　行人有下列行为之一的，处警告或者10元罚款：（一）不服从交警指挥的；（二）跨越、倚坐道路隔离设施的；
按共同前提逐项核对前两项归属
-/
def check_bed1f4886268_66 : Rule :=
  ⟨"行人有下列行为之一的，处警告或者10元罚款", .member, "不服从交警指挥的", "跨越、倚坐道路隔离设施的"⟩
theorem rule_bed1f4886268_66 (e : Evidence) (i : Position) :
    review check_bed1f4886268_66 e i = .listed ↔
    e.applies check_bed1f4886268_66 i (words check_bed1f4886268_66 i) = .yes ∧
    e.fact check_bed1f4886268_66 i (words check_bed1f4886268_66 i) = .yes :=
  positive_iff check_bed1f4886268_66 e i
example : tests check_bed1f4886268_66 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第七十条（节选）　乘车人有下列行为之一的，处警告或者50元罚款：（一）在高速公路上乘坐机动车前排座椅不系安全带的；（二）携带易燃易爆等危险品的；
按共同前提逐项核对前两项归属
-/
def check_bed1f4886268_70 : Rule :=
  ⟨"乘车人有下列行为之一的，处警告或者50元罚款", .member, "在高速公路上乘坐机动车前排座椅不系安全带的", "携带易燃易爆等危险品的"⟩
theorem rule_bed1f4886268_70 (e : Evidence) (i : Position) :
    review check_bed1f4886268_70 e i = .listed ↔
    e.applies check_bed1f4886268_70 i (words check_bed1f4886268_70 i) = .yes ∧
    e.fact check_bed1f4886268_70 i (words check_bed1f4886268_70 i) = .yes :=
  positive_iff check_bed1f4886268_70 e i
example : tests check_bed1f4886268_70 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第十五条（节选）　自治区、州（市、地）、县（市、区）、乡镇（街道）社会治安综合治理中心（网格化服务中心）负责组织、协调、指导本辖区内网格化服务工作，加强相关工作队伍建设与管理，具体履行下列职责：（一）组织协调辖区内社会治安防控体系建设；（二）了解社情民意，排查、梳理、处理各种不安定因素，组织开展社会治安和社会稳定形势动态监测和研判；
按共同前提逐项核对前两项归属
-/
def check_3daff42bd4b6_15 : Rule :=
  ⟨"自治区、州（市、地）、县（市、区）、乡镇（街道）社会治安综合治理中心（网格化服务中心）负责组织、协调、指导本辖区内网格化服务工作，加强相关工作队伍建设与管理，具体履行下列职责", .member, "组织协调辖区内社会治安防控体系建设", "了解社情民意，排查、梳理、处理各种不安定因素，组织开展社会治安和社会稳定形势动态监测和研判"⟩
theorem rule_3daff42bd4b6_15 (e : Evidence) (i : Position) :
    review check_3daff42bd4b6_15 e i = .listed ↔
    e.applies check_3daff42bd4b6_15 i (words check_3daff42bd4b6_15 i) = .yes ∧
    e.fact check_3daff42bd4b6_15 i (words check_3daff42bd4b6_15 i) = .yes :=
  positive_iff check_3daff42bd4b6_15 e i
example : tests check_3daff42bd4b6_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第三十条（节选）　吸毒成瘾人员有下列情形之一的，州、市（地）、县（市、区）公安机关可以责令其接受社区戒毒：（一）因吸毒被初次查获，有固定住所和稳定生活来源，具备家庭监护条件的；（二）妇女怀孕或者正在哺乳自己不满一周岁婴儿的；
按共同前提逐项核对前两项归属
-/
def check_2931ddd6b3a4_30 : Rule :=
  ⟨"吸毒成瘾人员有下列情形之一的，州、市（地）、县（市、区）公安机关可以责令其接受社区戒毒", .member, "因吸毒被初次查获，有固定住所和稳定生活来源，具备家庭监护条件的", "妇女怀孕或者正在哺乳自己不满一周岁婴儿的"⟩
theorem rule_2931ddd6b3a4_30 (e : Evidence) (i : Position) :
    review check_2931ddd6b3a4_30 e i = .listed ↔
    e.applies check_2931ddd6b3a4_30 i (words check_2931ddd6b3a4_30 i) = .yes ∧
    e.fact check_2931ddd6b3a4_30 i (words check_2931ddd6b3a4_30 i) = .yes :=
  positive_iff check_2931ddd6b3a4_30 e i
example : tests check_2931ddd6b3a4_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第三十三条（节选）　乡镇人民政府、街道办事处及其指定的基层组织开展社区戒毒、社区康复工作应当履行下列职责：（一）制定社区戒毒、社区康复人员的帮教和戒毒计划；（二）掌控社区戒毒、社区康复人员的动态，督促其履行社区戒毒、社区康复协议；
按共同前提逐项核对前两项归属
-/
def check_2931ddd6b3a4_33 : Rule :=
  ⟨"乡镇人民政府、街道办事处及其指定的基层组织开展社区戒毒、社区康复工作应当履行下列职责", .member, "制定社区戒毒、社区康复人员的帮教和戒毒计划", "掌控社区戒毒、社区康复人员的动态，督促其履行社区戒毒、社区康复协议"⟩
theorem rule_2931ddd6b3a4_33 (e : Evidence) (i : Position) :
    review check_2931ddd6b3a4_33 e i = .listed ↔
    e.applies check_2931ddd6b3a4_33 i (words check_2931ddd6b3a4_33 i) = .yes ∧
    e.fact check_2931ddd6b3a4_33 i (words check_2931ddd6b3a4_33 i) = .yes :=
  positive_iff check_2931ddd6b3a4_33 e i
example : tests check_2931ddd6b3a4_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第三十四条（节选）　乡镇人民政府、街道办事处应当在社区戒毒、社区康复人员报到后及时与其签订社区戒毒、社区康复协议，协议应当包括以下内容：（一）社区戒毒、社区康复人员享有的权利和可以获得的帮助；（二）社区戒毒、社区康复人员应当遵守的规定；
按共同前提逐项核对前两项归属
-/
def check_2931ddd6b3a4_34 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当在社区戒毒、社区康复人员报到后及时与其签订社区戒毒、社区康复协议，协议应当包括以下内容", .member, "社区戒毒、社区康复人员享有的权利和可以获得的帮助", "社区戒毒、社区康复人员应当遵守的规定"⟩
theorem rule_2931ddd6b3a4_34 (e : Evidence) (i : Position) :
    review check_2931ddd6b3a4_34 e i = .listed ↔
    e.applies check_2931ddd6b3a4_34 i (words check_2931ddd6b3a4_34 i) = .yes ∧
    e.fact check_2931ddd6b3a4_34 i (words check_2931ddd6b3a4_34 i) = .yes :=
  positive_iff check_2931ddd6b3a4_34 e i
example : tests check_2931ddd6b3a4_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第二十四条（节选）　辅警应当遵纪守法，服从公安机关的管理和人民警察的指挥，忠于职守，文明执勤，增强服务意识，维护群众利益，不得有下列行为：（一）散布有损宪法权威、中国共产党和国家声誉的言论，组织或者参加旨在反对宪法、中国共产党和国家的集会、游行、示威等活动；（二）泄露国家秘密、工作秘密或者因履行职责知悉的商业秘密、公民个人隐私和信息；
按共同前提逐项核对前两项归属
-/
def check_9287342dd5f6_24 : Rule :=
  ⟨"辅警应当遵纪守法，服从公安机关的管理和人民警察的指挥，忠于职守，文明执勤，增强服务意识，维护群众利益，不得有下列行为", .member, "散布有损宪法权威、中国共产党和国家声誉的言论，组织或者参加旨在反对宪法、中国共产党和国家的集会、游行、示威等活动", "泄露国家秘密、工作秘密或者因履行职责知悉的商业秘密、公民个人隐私和信息"⟩
theorem rule_9287342dd5f6_24 (e : Evidence) (i : Position) :
    review check_9287342dd5f6_24 e i = .listed ↔
    e.applies check_9287342dd5f6_24 i (words check_9287342dd5f6_24 i) = .yes ∧
    e.fact check_9287342dd5f6_24 i (words check_9287342dd5f6_24 i) = .yes :=
  positive_iff check_9287342dd5f6_24 e i
example : tests check_9287342dd5f6_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第五十六条（节选）　邮政企业、快递企业有下列行为之一的，由邮政管理机构责令改正，处一万元以上五万元以下罚款：（一）未在寄件人交寄的物品包装物上加盖或者粘贴验视标识的；（二）未按照国家标准和行业标准配备安全生产设备的；
按共同前提逐项核对前两项归属
-/
def check_2a37d639f7de_56 : Rule :=
  ⟨"邮政企业、快递企业有下列行为之一的，由邮政管理机构责令改正，处一万元以上五万元以下罚款", .member, "未在寄件人交寄的物品包装物上加盖或者粘贴验视标识的", "未按照国家标准和行业标准配备安全生产设备的"⟩
theorem rule_2a37d639f7de_56 (e : Evidence) (i : Position) :
    review check_2a37d639f7de_56 e i = .listed ↔
    e.applies check_2a37d639f7de_56 i (words check_2a37d639f7de_56 i) = .yes ∧
    e.fact check_2a37d639f7de_56 i (words check_2a37d639f7de_56 i) = .yes :=
  positive_iff check_2a37d639f7de_56 e i
example : tests check_2a37d639f7de_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第十八条（节选）　食品小作坊从事食品生产加工应当符合下列条件：（一）具有与生产经营规模、食品品种相适应的固定场所；（二）生产加工区应当满足设备布局和生产加工工艺流程的基本要求，加工场所面积与生产能力相适应，并与生活场所相隔离；
按共同前提逐项核对前两项归属
-/
def check_60dd0b435128_18 : Rule :=
  ⟨"食品小作坊从事食品生产加工应当符合下列条件", .member, "具有与生产经营规模、食品品种相适应的固定场所", "生产加工区应当满足设备布局和生产加工工艺流程的基本要求，加工场所面积与生产能力相适应，并与生活场所相隔离"⟩
theorem rule_60dd0b435128_18 (e : Evidence) (i : Position) :
    review check_60dd0b435128_18 e i = .listed ↔
    e.applies check_60dd0b435128_18 i (words check_60dd0b435128_18 i) = .yes ∧
    e.fact check_60dd0b435128_18 i (words check_60dd0b435128_18 i) = .yes :=
  positive_iff check_60dd0b435128_18 e i
example : tests check_60dd0b435128_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第四十三条（节选）　违反本条例规定，有下列情形之一的，由县级以上人民政府市场监督管理部门责令限期改正，给予警告；逾期不改的，对食品小作坊、小餐饮店、小食杂店处一千元以上五千元以下罚款，对食品摊贩处二百元以上五百元以下罚款；情节严重的，责令停产停业：（一）对餐厨废弃物未采取隔离、密闭、回收等措施的；（二）未亮证经营的；
按共同前提逐项核对前两项归属
-/
def check_60dd0b435128_43 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，由县级以上人民政府市场监督管理部门责令限期改正，给予警告；逾期不改的，对食品小作坊、小餐饮店、小食杂店处一千元以上五千元以下罚款，对食品摊贩处二百元以上五百元以下罚款；情节严重的，责令停产停业", .member, "对餐厨废弃物未采取隔离、密闭、回收等措施的", "未亮证经营的"⟩
theorem rule_60dd0b435128_43 (e : Evidence) (i : Position) :
    review check_60dd0b435128_43 e i = .listed ↔
    e.applies check_60dd0b435128_43 i (words check_60dd0b435128_43 i) = .yes ∧
    e.fact check_60dd0b435128_43 i (words check_60dd0b435128_43 i) = .yes :=
  positive_iff check_60dd0b435128_43 e i
example : tests check_60dd0b435128_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
