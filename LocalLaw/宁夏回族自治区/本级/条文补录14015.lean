import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第六十条（节选）　县级以上人民政府及其有关部门不得在相关区域采取要求相关行业、领域的市场主体普遍停产、停业的措施。
单项禁止记录核对
-/
def check_5c38f80eb4a8_60 : Rule :=
  ⟨"县级以上人民政府及其有关部门", ["不得在相关区域采取要求相关行业、领域的市场主体普遍停产、停业的措施"]⟩
theorem rule_5c38f80eb4a8_60 (e : Evidence) :
    (review check_5c38f80eb4a8_60 e = .noneOccurred ↔
      check_5c38f80eb4a8_60.prohibitions ≠ [] ∧ e.scope check_5c38f80eb4a8_60.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5c38f80eb4a8_60.prohibitions, e.occurred s = .no) ∧
    (review check_5c38f80eb4a8_60 e = .prohibitedSeen ↔
      check_5c38f80eb4a8_60.prohibitions ≠ [] ∧ e.scope check_5c38f80eb4a8_60.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5c38f80eb4a8_60.prohibitions, e.occurred s = .yes) :=
  outcomes check_5c38f80eb4a8_60 e
example : tests check_5c38f80eb4a8_60 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第四十八条（节选）　任何单位和个人不得侵占公共体育场地设施及其建设用地，不得擅自拆除公共体育场地设施，不得擅自改变公共体育场地设施的功能、用途或者妨碍其正常使用。
并列禁止记录核对
-/
def check_d998ad322815_48 : Rule :=
  ⟨"任何单位和个人", ["不得侵占公共体育场地设施及其建设用地", "不得擅自拆除公共体育场地设施", "不得擅自改变公共体育场地设施的功能、用途或者妨碍其正常使用"]⟩
theorem rule_d998ad322815_48 (e : Evidence) :
    (review check_d998ad322815_48 e = .noneOccurred ↔
      check_d998ad322815_48.prohibitions ≠ [] ∧ e.scope check_d998ad322815_48.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d998ad322815_48.prohibitions, e.occurred s = .no) ∧
    (review check_d998ad322815_48 e = .prohibitedSeen ↔
      check_d998ad322815_48.prohibitions ≠ [] ∧ e.scope check_d998ad322815_48.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d998ad322815_48.prohibitions, e.occurred s = .yes) :=
  outcomes check_d998ad322815_48 e
example : tests check_d998ad322815_48 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第十二条（节选）　在已建成和规划建设的热电联产、区域锅炉集中供热范围内，不得批准新建、扩建除供热调峰锅炉以及以清洁能源和可再生能源作为热源之外的其他永久性供热工程。
单项禁止记录核对
-/
def check_99fc5d1f9424_12 : Rule :=
  ⟨"在已建成和规划建设的热电联产、区域锅炉集中供热范围内，", ["不得批准新建、扩建除供热调峰锅炉以及以清洁能源和可再生能源作为热源之外的其他永久性供热工程"]⟩
theorem rule_99fc5d1f9424_12 (e : Evidence) :
    (review check_99fc5d1f9424_12 e = .noneOccurred ↔
      check_99fc5d1f9424_12.prohibitions ≠ [] ∧ e.scope check_99fc5d1f9424_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_99fc5d1f9424_12.prohibitions, e.occurred s = .no) ∧
    (review check_99fc5d1f9424_12 e = .prohibitedSeen ↔
      check_99fc5d1f9424_12.prohibitions ≠ [] ∧ e.scope check_99fc5d1f9424_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_99fc5d1f9424_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_99fc5d1f9424_12 e
example : tests check_99fc5d1f9424_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第十四条（节选）　用人单位与劳动者订立劳动合同，不得扣押劳动者的居民身份证或者其他合法证件，不得强迫劳动者集资、入股，不得以任何理由和形式收取劳动者抵押金、抵押物、保证金等。
并列禁止记录核对
-/
def check_99e644f36e45_14 : Rule :=
  ⟨"用人单位与劳动者订立劳动合同，", ["不得扣押劳动者的居民身份证或者其他合法证件", "不得强迫劳动者集资、入股", "不得以任何理由和形式收取劳动者抵押金、抵押物、保证金等"]⟩
theorem rule_99e644f36e45_14 (e : Evidence) :
    (review check_99e644f36e45_14 e = .noneOccurred ↔
      check_99e644f36e45_14.prohibitions ≠ [] ∧ e.scope check_99e644f36e45_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_99e644f36e45_14.prohibitions, e.occurred s = .no) ∧
    (review check_99e644f36e45_14 e = .prohibitedSeen ↔
      check_99e644f36e45_14.prohibitions ≠ [] ∧ e.scope check_99e644f36e45_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_99e644f36e45_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_99e644f36e45_14 e
example : tests check_99e644f36e45_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第三十一条（节选）　审计机关采取前两款规定的措施，不得影响被审计单位合法的业务活动和生产经营活动。
单项禁止记录核对
-/
def check_4fb2fbdb2a09_31 : Rule :=
  ⟨"审计机关采取前两款规定的措施，", ["不得影响被审计单位合法的业务活动和生产经营活动"]⟩
theorem rule_4fb2fbdb2a09_31 (e : Evidence) :
    (review check_4fb2fbdb2a09_31 e = .noneOccurred ↔
      check_4fb2fbdb2a09_31.prohibitions ≠ [] ∧ e.scope check_4fb2fbdb2a09_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4fb2fbdb2a09_31.prohibitions, e.occurred s = .no) ∧
    (review check_4fb2fbdb2a09_31 e = .prohibitedSeen ↔
      check_4fb2fbdb2a09_31.prohibitions ≠ [] ∧ e.scope check_4fb2fbdb2a09_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4fb2fbdb2a09_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_4fb2fbdb2a09_31 e
example : tests check_4fb2fbdb2a09_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第二十五条（节选）　各级人民政府和有关部门及其工作人员不得利用行政权力，限定发包单位将招标发包的建筑工程发包给指定的承包单位，不得以任何名义或方式非法干预正当的招标投标活动，不得在工程承包发包中索贿、受贿。
并列禁止记录核对
-/
def check_270a545e5fe5_25 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员", ["不得利用行政权力，限定发包单位将招标发包的建筑工程发包给指定的承包单位", "不得以任何名义或方式非法干预正当的招标投标活动", "不得在工程承包发包中索贿、受贿"]⟩
theorem rule_270a545e5fe5_25 (e : Evidence) :
    (review check_270a545e5fe5_25 e = .noneOccurred ↔
      check_270a545e5fe5_25.prohibitions ≠ [] ∧ e.scope check_270a545e5fe5_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_270a545e5fe5_25.prohibitions, e.occurred s = .no) ∧
    (review check_270a545e5fe5_25 e = .prohibitedSeen ↔
      check_270a545e5fe5_25.prohibitions ≠ [] ∧ e.scope check_270a545e5fe5_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_270a545e5fe5_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_270a545e5fe5_25 e
example : tests check_270a545e5fe5_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第二十二条（节选）　任何组织和个人不得强行指派志愿者、志愿服务组织提供服务，不得以志愿服务组织、志愿服务活动、志愿者的名义进行营利性活动。
并列禁止记录核对
-/
def check_2ee503995010_22 : Rule :=
  ⟨"任何组织和个人", ["不得强行指派志愿者、志愿服务组织提供服务", "不得以志愿服务组织、志愿服务活动、志愿者的名义进行营利性活动"]⟩
theorem rule_2ee503995010_22 (e : Evidence) :
    (review check_2ee503995010_22 e = .noneOccurred ↔
      check_2ee503995010_22.prohibitions ≠ [] ∧ e.scope check_2ee503995010_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2ee503995010_22.prohibitions, e.occurred s = .no) ∧
    (review check_2ee503995010_22 e = .prohibitedSeen ↔
      check_2ee503995010_22.prohibitions ≠ [] ∧ e.scope check_2ee503995010_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2ee503995010_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_2ee503995010_22 e
example : tests check_2ee503995010_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第二十三条（节选）　开展募捐活动，不得通过虚构事实等方式欺骗、诱导募捐对象实施捐赠，不得摊派或者变相摊派，不得妨碍公共秩序、企业生产经营和居民生活。
并列禁止记录核对
-/
def check_7d1cdf90eea6_23 : Rule :=
  ⟨"开展募捐活动，", ["不得通过虚构事实等方式欺骗、诱导募捐对象实施捐赠", "不得摊派或者变相摊派", "不得妨碍公共秩序、企业生产经营和居民生活"]⟩
theorem rule_7d1cdf90eea6_23 (e : Evidence) :
    (review check_7d1cdf90eea6_23 e = .noneOccurred ↔
      check_7d1cdf90eea6_23.prohibitions ≠ [] ∧ e.scope check_7d1cdf90eea6_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7d1cdf90eea6_23.prohibitions, e.occurred s = .no) ∧
    (review check_7d1cdf90eea6_23 e = .prohibitedSeen ↔
      check_7d1cdf90eea6_23.prohibitions ≠ [] ∧ e.scope check_7d1cdf90eea6_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7d1cdf90eea6_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_7d1cdf90eea6_23 e
example : tests check_7d1cdf90eea6_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第三十三条（节选）　生产、加工枸杞及其制品，不得使用不符合质量安全标准的枸杞做原料，不得伪造枸杞原料的原始记录、生产记录和产地，不得伪造或者冒用他人厂名、厂址。
并列禁止记录核对
-/
def check_acb9fa39af93_33 : Rule :=
  ⟨"生产、加工枸杞及其制品，", ["不得使用不符合质量安全标准的枸杞做原料", "不得伪造枸杞原料的原始记录、生产记录和产地", "不得伪造或者冒用他人厂名、厂址"]⟩
theorem rule_acb9fa39af93_33 (e : Evidence) :
    (review check_acb9fa39af93_33 e = .noneOccurred ↔
      check_acb9fa39af93_33.prohibitions ≠ [] ∧ e.scope check_acb9fa39af93_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_acb9fa39af93_33.prohibitions, e.occurred s = .no) ∧
    (review check_acb9fa39af93_33 e = .prohibitedSeen ↔
      check_acb9fa39af93_33.prohibitions ≠ [] ∧ e.scope check_acb9fa39af93_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_acb9fa39af93_33.prohibitions, e.occurred s = .yes) :=
  outcomes check_acb9fa39af93_33 e
example : tests check_acb9fa39af93_33 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第二十二条（节选）　没有《清真食品准营证》的企业和个体工商户，不得发布或者委托发布清真食品广告。
单项禁止记录核对
-/
def check_90ce0cc03161_22 : Rule :=
  ⟨"没有《清真食品准营证》的企业和个体工商户，", ["不得发布或者委托发布清真食品广告"]⟩
theorem rule_90ce0cc03161_22 (e : Evidence) :
    (review check_90ce0cc03161_22 e = .noneOccurred ↔
      check_90ce0cc03161_22.prohibitions ≠ [] ∧ e.scope check_90ce0cc03161_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_90ce0cc03161_22.prohibitions, e.occurred s = .no) ∧
    (review check_90ce0cc03161_22 e = .prohibitedSeen ↔
      check_90ce0cc03161_22.prohibitions ≠ [] ∧ e.scope check_90ce0cc03161_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_90ce0cc03161_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_90ce0cc03161_22 e
example : tests check_90ce0cc03161_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第三十八条（节选）　机关、事业单位的室内区域禁止吸烟。
单项禁止记录核对
-/
def check_7927c0488fde_38 : Rule :=
  ⟨"机关、事业单位的室内区域", ["禁止吸烟"]⟩
theorem rule_7927c0488fde_38 (e : Evidence) :
    (review check_7927c0488fde_38 e = .noneOccurred ↔
      check_7927c0488fde_38.prohibitions ≠ [] ∧ e.scope check_7927c0488fde_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7927c0488fde_38.prohibitions, e.occurred s = .no) ∧
    (review check_7927c0488fde_38 e = .prohibitedSeen ↔
      check_7927c0488fde_38.prohibitions ≠ [] ∧ e.scope check_7927c0488fde_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7927c0488fde_38.prohibitions, e.occurred s = .yes) :=
  outcomes check_7927c0488fde_38 e
example : tests check_7927c0488fde_38 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第二十四条（节选）　物业服务合同终止前，或者物业服务企业未依照合同履行告知义务、未办理退出交接手续，不得擅自撤离物业管理区域、停止物业服务。
单项禁止记录核对
-/
def check_165598f092ac_24 : Rule :=
  ⟨"物业服务合同终止前，或者物业服务企业未依照合同履行告知义务、未办理退出交接手续，", ["不得擅自撤离物业管理区域、停止物业服务"]⟩
theorem rule_165598f092ac_24 (e : Evidence) :
    (review check_165598f092ac_24 e = .noneOccurred ↔
      check_165598f092ac_24.prohibitions ≠ [] ∧ e.scope check_165598f092ac_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_165598f092ac_24.prohibitions, e.occurred s = .no) ∧
    (review check_165598f092ac_24 e = .prohibitedSeen ↔
      check_165598f092ac_24.prohibitions ≠ [] ∧ e.scope check_165598f092ac_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_165598f092ac_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_165598f092ac_24 e
example : tests check_165598f092ac_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第三条（节选）　任何组织或者个人不得以任何形式强迫、欺骗或者利诱他人捐献眼角膜，不得利用眼角膜捐献牟取非法利益，不得买卖眼角膜。
并列禁止记录核对
-/
def check_e5bb3bfddc0f_3 : Rule :=
  ⟨"任何组织或者个人", ["不得以任何形式强迫、欺骗或者利诱他人捐献眼角膜", "不得利用眼角膜捐献牟取非法利益", "不得买卖眼角膜"]⟩
theorem rule_e5bb3bfddc0f_3 (e : Evidence) :
    (review check_e5bb3bfddc0f_3 e = .noneOccurred ↔
      check_e5bb3bfddc0f_3.prohibitions ≠ [] ∧ e.scope check_e5bb3bfddc0f_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e5bb3bfddc0f_3.prohibitions, e.occurred s = .no) ∧
    (review check_e5bb3bfddc0f_3 e = .prohibitedSeen ↔
      check_e5bb3bfddc0f_3.prohibitions ≠ [] ∧ e.scope check_e5bb3bfddc0f_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e5bb3bfddc0f_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_e5bb3bfddc0f_3 e
example : tests check_e5bb3bfddc0f_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第三条（节选）　知识产权保护及相关活动遵循全面保护、激励创新、有效运用、科学管理、优化服务原则，不得损害国家安全利益、社会公共利益和他人合法权益。
单项禁止记录核对
-/
def check_34823ee79c50_3 : Rule :=
  ⟨"知识产权保护及相关活动遵循全面保护、激励创新、有效运用、科学管理、优化服务原则，", ["不得损害国家安全利益、社会公共利益和他人合法权益"]⟩
theorem rule_34823ee79c50_3 (e : Evidence) :
    (review check_34823ee79c50_3 e = .noneOccurred ↔
      check_34823ee79c50_3.prohibitions ≠ [] ∧ e.scope check_34823ee79c50_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_34823ee79c50_3.prohibitions, e.occurred s = .no) ∧
    (review check_34823ee79c50_3 e = .prohibitedSeen ↔
      check_34823ee79c50_3.prohibitions ≠ [] ∧ e.scope check_34823ee79c50_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_34823ee79c50_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_34823ee79c50_3 e
example : tests check_34823ee79c50_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第六十七条（节选）　行政复议机关受理行政复议申请，不得向申请人收取任何费用。
单项禁止记录核对
-/
def check_df8f935d28cb_67 : Rule :=
  ⟨"行政复议机关受理行政复议申请，", ["不得向申请人收取任何费用"]⟩
theorem rule_df8f935d28cb_67 (e : Evidence) :
    (review check_df8f935d28cb_67 e = .noneOccurred ↔
      check_df8f935d28cb_67.prohibitions ≠ [] ∧ e.scope check_df8f935d28cb_67.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_df8f935d28cb_67.prohibitions, e.occurred s = .no) ∧
    (review check_df8f935d28cb_67 e = .prohibitedSeen ↔
      check_df8f935d28cb_67.prohibitions ≠ [] ∧ e.scope check_df8f935d28cb_67.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_df8f935d28cb_67.prohibitions, e.occurred s = .yes) :=
  outcomes check_df8f935d28cb_67 e
example : tests check_df8f935d28cb_67 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第六十条（节选）　重型、大型、中型机动车除超车或者交通信号指示通行外，不得占用高速公路快速车道行驶。
单项禁止记录核对
-/
def check_50e39f718b2e_60 : Rule :=
  ⟨"重型、大型、中型机动车除超车或者交通信号指示通行外，", ["不得占用高速公路快速车道行驶"]⟩
theorem rule_50e39f718b2e_60 (e : Evidence) :
    (review check_50e39f718b2e_60 e = .noneOccurred ↔
      check_50e39f718b2e_60.prohibitions ≠ [] ∧ e.scope check_50e39f718b2e_60.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_50e39f718b2e_60.prohibitions, e.occurred s = .no) ∧
    (review check_50e39f718b2e_60 e = .prohibitedSeen ↔
      check_50e39f718b2e_60.prohibitions ≠ [] ∧ e.scope check_50e39f718b2e_60.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_50e39f718b2e_60.prohibitions, e.occurred s = .yes) :=
  outcomes check_50e39f718b2e_60 e
example : tests check_50e39f718b2e_60 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
