import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第三十六条（节选）　支持有条件的区人民政府及有关部门根据国民经济和社会发展规划、国土空间规划、体育产业发展规划，规范引导体育产业园区、体育运动类特色小镇、体育专业楼宇等建设，促进体育产业集聚发展。
单项政策用词核对
-/
def check_5ebc768aea75_36 : Rule :=
  ⟨"", "有条件的区人民政府及有关部门根据国民经济和社会发展规划、国土空间规划、体育产业发展规划，规范引导体育产业园区、体育运动类特色小镇、体育专业楼宇等建设，促进体育产业集聚发展", .support, none⟩
theorem rule_5ebc768aea75_36 (e : Evidence) (t : Term) :
    review check_5ebc768aea75_36 e t = .stated ↔
    e.applies check_5ebc768aea75_36 = .yes ∧ e.matchesTopic check_5ebc768aea75_36 = .yes ∧
    (t = check_5ebc768aea75_36.main ∨ check_5ebc768aea75_36.paired = some t) :=
  stated_iff check_5ebc768aea75_36 e t
example : tests check_5ebc768aea75_36 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第五十七条（节选）　支持市、区非诉讼争议解决中心和有条件的单位建立心理工作室，引入心理咨询师参与矛盾纠纷化解工作，为当事人提供专业的心理辅导、情绪疏解、家庭关系调适等心理疏导服务。
单项政策用词核对
-/
def check_6fc2556db1f8_57 : Rule :=
  ⟨"", "市、区非诉讼争议解决中心和有条件的单位建立心理工作室，引入心理咨询师参与矛盾纠纷化解工作，为当事人提供专业的心理辅导、情绪疏解、家庭关系调适等心理疏导服务", .support, none⟩
theorem rule_6fc2556db1f8_57 (e : Evidence) (t : Term) :
    review check_6fc2556db1f8_57 e t = .stated ↔
    e.applies check_6fc2556db1f8_57 = .yes ∧ e.matchesTopic check_6fc2556db1f8_57 = .yes ∧
    (t = check_6fc2556db1f8_57.main ∨ check_6fc2556db1f8_57.paired = some t) :=
  stated_iff check_6fc2556db1f8_57 e t
example : tests check_6fc2556db1f8_57 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第十二条（节选）　鼓励保险机构加强对家庭农场的综合保险服务，建立健全包括农作物生产和农产品运输、储存、加工、销售等全流程风险保障体系，扩大农业保险覆盖范围。
单项政策用词核对
-/
def check_b4a32d80851a_12 : Rule :=
  ⟨"", "保险机构加强对家庭农场的综合保险服务，建立健全包括农作物生产和农产品运输、储存、加工、销售等全流程风险保障体系，扩大农业保险覆盖范围", .encourage, none⟩
theorem rule_b4a32d80851a_12 (e : Evidence) (t : Term) :
    review check_b4a32d80851a_12 e t = .stated ↔
    e.applies check_b4a32d80851a_12 = .yes ∧ e.matchesTopic check_b4a32d80851a_12 = .yes ∧
    (t = check_b4a32d80851a_12.main ∨ check_b4a32d80851a_12.paired = some t) :=
  stated_iff check_b4a32d80851a_12 e t
example : tests check_b4a32d80851a_12 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第二十七条（节选）　本市支持养老服务机构开展社区日间照护服务，为有需要的老年人提供照料护理、康复辅助、精神慰藉、文化娱乐、交通接送等服务。
单项政策用词核对
-/
def check_47edc0560861_27 : Rule :=
  ⟨"本市", "养老服务机构开展社区日间照护服务，为有需要的老年人提供照料护理、康复辅助、精神慰藉、文化娱乐、交通接送等服务", .support, none⟩
theorem rule_47edc0560861_27 (e : Evidence) (t : Term) :
    review check_47edc0560861_27 e t = .stated ↔
    e.applies check_47edc0560861_27 = .yes ∧ e.matchesTopic check_47edc0560861_27 = .yes ∧
    (t = check_47edc0560861_27.main ∨ check_47edc0560861_27.paired = some t) :=
  stated_iff check_47edc0560861_27 e t
example : tests check_47edc0560861_27 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第四十三条（节选）　鼓励鉴定机构、鉴定人加入市司法鉴定协会。
单项政策用词核对
-/
def check_48d2c42b3aa9_43 : Rule :=
  ⟨"", "鉴定机构、鉴定人加入市司法鉴定协会", .encourage, none⟩
theorem rule_48d2c42b3aa9_43 (e : Evidence) (t : Term) :
    review check_48d2c42b3aa9_43 e t = .stated ↔
    e.applies check_48d2c42b3aa9_43 = .yes ∧ e.matchesTopic check_48d2c42b3aa9_43 = .yes ∧
    (t = check_48d2c42b3aa9_43.main ∨ check_48d2c42b3aa9_43.paired = some t) :=
  stated_iff check_48d2c42b3aa9_43 e t
example : tests check_48d2c42b3aa9_43 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第二十七条（节选）　鼓励地方金融组织建立行业自律组织。
单项政策用词核对
-/
def check_973b23b2ff80_27 : Rule :=
  ⟨"", "地方金融组织建立行业自律组织", .encourage, none⟩
theorem rule_973b23b2ff80_27 (e : Evidence) (t : Term) :
    review check_973b23b2ff80_27 e t = .stated ↔
    e.applies check_973b23b2ff80_27 = .yes ∧ e.matchesTopic check_973b23b2ff80_27 = .yes ∧
    (t = check_973b23b2ff80_27.main ∨ check_973b23b2ff80_27.paired = some t) :=
  stated_iff check_973b23b2ff80_27 e t
example : tests check_973b23b2ff80_27 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第三十五条（节选）　鼓励其他资金投资的建设工程的施工发包和承包采用工程量清单方式计价。
单项政策用词核对
-/
def check_0520e5e1d2ae_35 : Rule :=
  ⟨"", "其他资金投资的建设工程的施工发包和承包采用工程量清单方式计价", .encourage, none⟩
theorem rule_0520e5e1d2ae_35 (e : Evidence) (t : Term) :
    review check_0520e5e1d2ae_35 e t = .stated ↔
    e.applies check_0520e5e1d2ae_35 = .yes ∧ e.matchesTopic check_0520e5e1d2ae_35 = .yes ∧
    (t = check_0520e5e1d2ae_35.main ∨ check_0520e5e1d2ae_35.paired = some t) :=
  stated_iff check_0520e5e1d2ae_35 e t
example : tests check_0520e5e1d2ae_35 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第九条（节选）　鼓励慈善领域的国内与国际合作交流，引导慈善组织有序开展慈善活动、人才培养等方面的合作交流。
单项政策用词核对
-/
def check_c72788648042_9 : Rule :=
  ⟨"", "慈善领域的国内与国际合作交流，引导慈善组织有序开展慈善活动、人才培养等方面的合作交流", .encourage, none⟩
theorem rule_c72788648042_9 (e : Evidence) (t : Term) :
    review check_c72788648042_9 e t = .stated ↔
    e.applies check_c72788648042_9 = .yes ∧ e.matchesTopic check_c72788648042_9 = .yes ∧
    (t = check_c72788648042_9.main ∨ check_c72788648042_9.paired = some t) :=
  stated_iff check_c72788648042_9 e t
example : tests check_c72788648042_9 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第三十五条（节选）　鼓励慈善信托的委托人根据需要设置信托监察人。
单项政策用词核对
-/
def check_c72788648042_35 : Rule :=
  ⟨"", "慈善信托的委托人根据需要设置信托监察人", .encourage, none⟩
theorem rule_c72788648042_35 (e : Evidence) (t : Term) :
    review check_c72788648042_35 e t = .stated ↔
    e.applies check_c72788648042_35 = .yes ∧ e.matchesTopic check_c72788648042_35 = .yes ∧
    (t = check_c72788648042_35.main ∨ check_c72788648042_35.paired = some t) :=
  stated_iff check_c72788648042_35 e t
example : tests check_c72788648042_35 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第三十三条（节选）　本市提倡母乳喂养婴儿，提高母乳喂养率。
单项政策用词核对
-/
def check_014077948906_33 : Rule :=
  ⟨"本市", "母乳喂养婴儿，提高母乳喂养率", .promote, none⟩
theorem rule_014077948906_33 (e : Evidence) (t : Term) :
    review check_014077948906_33 e t = .stated ↔
    e.applies check_014077948906_33 = .yes ∧ e.matchesTopic check_014077948906_33 = .yes ∧
    (t = check_014077948906_33.main ∨ check_014077948906_33.paired = some t) :=
  stated_iff check_014077948906_33 e t
example : tests check_014077948906_33 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第三条（节选）　本市提倡十八周岁至五十五周岁（以下称适龄）的健康公民自愿献血。
单项政策用词核对
-/
def check_467b73f31d73_3 : Rule :=
  ⟨"本市", "十八周岁至五十五周岁（以下称适龄）的健康公民自愿献血", .promote, none⟩
theorem rule_467b73f31d73_3 (e : Evidence) (t : Term) :
    review check_467b73f31d73_3 e t = .stated ↔
    e.applies check_467b73f31d73_3 = .yes ∧ e.matchesTopic check_467b73f31d73_3 = .yes ∧
    (t = check_467b73f31d73_3.main ∨ check_467b73f31d73_3.paired = some t) :=
  stated_iff check_467b73f31d73_3 e t
example : tests check_467b73f31d73_3 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第二十三条（节选）　本市支持高等院校、科研机构和第三方专业机构等开展种子检验技术研发和特异性、一致性、稳定性测试等品种测试，提供种质资源鉴定评价、品种真实性和纯度分子鉴定等技术服务。
单项政策用词核对
-/
def check_9e25e61ea8fc_23 : Rule :=
  ⟨"本市", "高等院校、科研机构和第三方专业机构等开展种子检验技术研发和特异性、一致性、稳定性测试等品种测试，提供种质资源鉴定评价、品种真实性和纯度分子鉴定等技术服务", .support, none⟩
theorem rule_9e25e61ea8fc_23 (e : Evidence) (t : Term) :
    review check_9e25e61ea8fc_23 e t = .stated ↔
    e.applies check_9e25e61ea8fc_23 = .yes ∧ e.matchesTopic check_9e25e61ea8fc_23 = .yes ∧
    (t = check_9e25e61ea8fc_23.main ∨ check_9e25e61ea8fc_23.paired = some t) :=
  stated_iff check_9e25e61ea8fc_23 e t
example : tests check_9e25e61ea8fc_23 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第三十七条（节选）　支持其依法利用行业数据，推动行业数据与公共数据融合应用。
单项政策用词核对
-/
def check_3795c534d58a_37 : Rule :=
  ⟨"", "其依法利用行业数据，推动行业数据与公共数据融合应用", .support, none⟩
theorem rule_3795c534d58a_37 (e : Evidence) (t : Term) :
    review check_3795c534d58a_37 e t = .stated ↔
    e.applies check_3795c534d58a_37 = .yes ∧ e.matchesTopic check_3795c534d58a_37 = .yes ∧
    (t = check_3795c534d58a_37.main ∨ check_3795c534d58a_37.paired = some t) :=
  stated_iff check_3795c534d58a_37 e t
example : tests check_3795c534d58a_37 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第五十三条（节选）　本市倡导出行优先选择公共交通；
单项政策用词核对
-/
def check_6554fedcb342_53 : Rule :=
  ⟨"本市", "出行优先选择公共交通", .advocate, none⟩
theorem rule_6554fedcb342_53 (e : Evidence) (t : Term) :
    review check_6554fedcb342_53 e t = .stated ↔
    e.applies check_6554fedcb342_53 = .yes ∧ e.matchesTopic check_6554fedcb342_53 = .yes ∧
    (t = check_6554fedcb342_53.main ∨ check_6554fedcb342_53.paired = some t) :=
  stated_iff check_6554fedcb342_53 e t
example : tests check_6554fedcb342_53 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第八条（节选）　本市鼓励铁路安全领域的科学技术研究，加快新技术、新工艺、新材料、新设备的研发和推广应用。
单项政策用词核对
-/
def check_3e5067337c17_8 : Rule :=
  ⟨"本市", "铁路安全领域的科学技术研究，加快新技术、新工艺、新材料、新设备的研发和推广应用", .encourage, none⟩
theorem rule_3e5067337c17_8 (e : Evidence) (t : Term) :
    review check_3e5067337c17_8 e t = .stated ↔
    e.applies check_3e5067337c17_8 = .yes ∧ e.matchesTopic check_3e5067337c17_8 = .yes ∧
    (t = check_3e5067337c17_8.main ∨ check_3e5067337c17_8.paired = some t) :=
  stated_iff check_3e5067337c17_8 e t
example : tests check_3e5067337c17_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第八条（节选）　鼓励和支持其他社会组织、公民、法人通过研究、收藏、展示、传承、捐赠、志愿服务等方式，参与非物质文化遗产保护工作。
两项政策用词核对
-/
def check_866ab8169fa6_8 : Rule :=
  ⟨"", "其他社会组织、公民、法人通过研究、收藏、展示、传承、捐赠、志愿服务等方式，参与非物质文化遗产保护工作", .encourage, (some .support)⟩
theorem rule_866ab8169fa6_8 (e : Evidence) (t : Term) :
    review check_866ab8169fa6_8 e t = .stated ↔
    e.applies check_866ab8169fa6_8 = .yes ∧ e.matchesTopic check_866ab8169fa6_8 = .yes ∧
    (t = check_866ab8169fa6_8.main ∨ check_866ab8169fa6_8.paired = some t) :=
  stated_iff check_866ab8169fa6_8 e t
example : tests check_866ab8169fa6_8 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第三十六条（节选）　鼓励和支持其他地区具有特色的非物质文化遗产代表性项目在本市传承、传播，并与本土文化融合发展。
两项政策用词核对
-/
def check_866ab8169fa6_36 : Rule :=
  ⟨"", "其他地区具有特色的非物质文化遗产代表性项目在本市传承、传播，并与本土文化融合发展", .encourage, (some .support)⟩
theorem rule_866ab8169fa6_36 (e : Evidence) (t : Term) :
    review check_866ab8169fa6_36 e t = .stated ↔
    e.applies check_866ab8169fa6_36 = .yes ∧ e.matchesTopic check_866ab8169fa6_36 = .yes ∧
    (t = check_866ab8169fa6_36.main ∨ check_866ab8169fa6_36.paired = some t) :=
  stated_iff check_866ab8169fa6_36 e t
example : tests check_866ab8169fa6_36 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
