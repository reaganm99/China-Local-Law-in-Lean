import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第二十九条（节选）　建设防洪、改善水环境、生态保护、航运和道路等公共设施的，应当依法向风景区管委会提出申请。
条件义务
-/
def check_423e666bec29_29 : Clause := .duty "建设防洪、改善水环境、生态保护、航运和道路等公共设施的" "" "依法向风景区管委会提出申请"
theorem rule_423e666bec29_29 (f : Key → Fact) :
    evaluate check_423e666bec29_29 f = .opposed ↔ Opposed check_423e666bec29_29 f :=
  opposed_iff _ _
example : probes check_423e666bec29_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第十条（节选）　单位与职工终止劳动关系的，应当为职工办理住房公积金账户转移或者封存手续。
条件义务
-/
def check_e181b4e11718_10 : Clause := .duty "单位与职工终止劳动关系的" "" "为职工办理住房公积金账户转移或者封存手续"
theorem rule_e181b4e11718_10 (f : Key → Fact) :
    evaluate check_e181b4e11718_10 f = .opposed ↔ Opposed check_e181b4e11718_10 f :=
  opposed_iff _ _
example : probes check_e181b4e11718_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第十四条（节选）　单位在技术或者产品进出口中涉及专利的，应当向项目主管部门出具专利检索报告。
条件义务
-/
def check_fdfd0380d46d_14 : Clause := .duty "单位在技术或者产品进出口中涉及专利的" "" "向项目主管部门出具专利检索报告"
theorem rule_fdfd0380d46d_14 (f : Key → Fact) :
    evaluate check_fdfd0380d46d_14 f = .opposed ↔ Opposed check_fdfd0380d46d_14 f :=
  opposed_iff _ _
example : probes check_fdfd0380d46d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第十五条（节选）　专利权人或者专利实施被许可人在其产品、产品包装或者产品说明书上标明专利标记的，应当同时标注专利类别和专利号。
条件义务
-/
def check_fdfd0380d46d_15 : Clause := .duty "专利权人或者专利实施被许可人在其产品、产品包装或者产品说明书上标明专利标记的" "" "同时标注专利类别和专利号"
theorem rule_fdfd0380d46d_15 (f : Key → Fact) :
    evaluate check_fdfd0380d46d_15 f = .opposed ↔ Opposed check_fdfd0380d46d_15 f :=
  opposed_iff _ _
example : probes check_fdfd0380d46d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第十四条（节选）　学校或者教育部门发现学校周边存在危害学生人身安全的情形或者重大安全隐患的，应当及时采取有效预防措施并向所在地的区人民政府和有关部门报告。
条件义务
-/
def check_7833e3d77cd0_14 : Clause := .duty "学校或者教育部门发现学校周边存在危害学生人身安全的情形或者重大安全隐患的" "" "及时采取有效预防措施并向所在地的区人民政府和有关部门报告"
theorem rule_7833e3d77cd0_14 (f : Key → Fact) :
    evaluate check_7833e3d77cd0_14 f = .opposed ↔ Opposed check_7833e3d77cd0_14 f :=
  opposed_iff _ _
example : probes check_7833e3d77cd0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第三十条（节选）　学生需要提前离校或者离开校外活动队伍的，应当说明理由并经监护人、班主任或者其他学校指定人员的同意。
条件义务
-/
def check_7833e3d77cd0_30 : Clause := .duty "学生需要提前离校或者离开校外活动队伍的" "" "说明理由并经监护人、班主任或者其他学校指定人员的同意"
theorem rule_7833e3d77cd0_30 (f : Key → Fact) :
    evaluate check_7833e3d77cd0_30 f = .opposed ↔ Opposed check_7833e3d77cd0_30 f :=
  opposed_iff _ _
example : probes check_7833e3d77cd0_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第二十六条（节选）　人力资源服务机构通过互联网提供人力资源服务的，应当遵守网络安全、互联网信息服务管理和个人信息保护的有关规定。
条件义务
-/
def check_c217686a9158_26 : Clause := .duty "人力资源服务机构通过互联网提供人力资源服务的" "" "遵守网络安全、互联网信息服务管理和个人信息保护的有关规定"
theorem rule_c217686a9158_26 (f : Key → Fact) :
    evaluate check_c217686a9158_26 f = .opposed ↔ Opposed check_c217686a9158_26 f :=
  opposed_iff _ _
example : probes check_c217686a9158_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第三十七条（节选）　对住所地不在本市的经营性人力资源服务机构实施行政处罚的，有关部门应当将处罚决定通报机构住所地的人力资源主管部门。
条件义务
-/
def check_c217686a9158_37 : Clause := .duty "对住所地不在本市的经营性人力资源服务机构实施行政处罚的" "有关部门" "将处罚决定通报机构住所地的人力资源主管部门"
theorem rule_c217686a9158_37 (f : Key → Fact) :
    evaluate check_c217686a9158_37 f = .opposed ↔ Opposed check_c217686a9158_37 f :=
  opposed_iff _ _
example : probes check_c217686a9158_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第三十三条（节选）　答复内容涉及国家秘密的，承办单位应当按照国家有关保密规定向代表作出书面说明。
条件义务
-/
def check_17f5b6d06518_33 : Clause := .duty "答复内容涉及国家秘密的" "承办单位" "按照国家有关保密规定向代表作出书面说明"
theorem rule_17f5b6d06518_33 (f : Key → Fact) :
    evaluate check_17f5b6d06518_33 f = .opposed ↔ Opposed check_17f5b6d06518_33 f :=
  opposed_iff _ _
example : probes check_17f5b6d06518_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第三十五条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_e5f148387d01_35 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_e5f148387d01_35 (f : Key → Fact) :
    evaluate check_e5f148387d01_35 f = .opposed ↔ Opposed check_e5f148387d01_35 f :=
  opposed_iff _ _
example : probes check_e5f148387d01_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第四十九条（节选）　地方性法规部分条文被修改或者废止的，必须公布新的地方性法规文本。
条件义务
-/
def check_e5f148387d01_49 : Clause := .duty "地方性法规部分条文被修改或者废止的" "" "公布新的地方性法规文本"
theorem rule_e5f148387d01_49 (f : Key → Fact) :
    evaluate check_e5f148387d01_49 f = .opposed ↔ Opposed check_e5f148387d01_49 f :=
  opposed_iff _ _
example : probes check_e5f148387d01_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36
原文节选
第十五条（节选）　建设单位未按照规定办理修建防空地下室审批手续或者缴纳人民防空工程易地建设费的，建设部门不得办理其建设项目施工的发证手续。
条件禁止
-/
def check_5ddc593e2fa8_15 : Clause := .ban "建设单位未按照规定办理修建防空地下室审批手续或者缴纳人民防空工程易地建设费的" "建设部门" "办理其建设项目施工的发证手续"
theorem rule_5ddc593e2fa8_15 (f : Key → Fact) :
    evaluate check_5ddc593e2fa8_15 f = .opposed ↔ Opposed check_5ddc593e2fa8_15 f :=
  opposed_iff _ _
example : probes check_5ddc593e2fa8_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第十七条（节选）　因自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件造成企业普遍性生产经营困难的，应当采取救助、补偿、补贴、减免、安置等纾困帮扶措施。
条件义务
-/
def check_eea03cf3f952_17 : Clause := .duty "因自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件造成企业普遍性生产经营困难的" "" "采取救助、补偿、补贴、减免、安置等纾困帮扶措施"
theorem rule_eea03cf3f952_17 (f : Key → Fact) :
    evaluate check_eea03cf3f952_17 f = .opposed ↔ Opposed check_eea03cf3f952_17 f :=
  opposed_iff _ _
example : probes check_eea03cf3f952_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第三十一条（节选）　对因捏造事实、诬告陷害等原因致使企业和企业经营者受到错误处理的，有关国家机关应当依法及时予以纠正。
条件义务
-/
def check_eea03cf3f952_31 : Clause := .duty "对因捏造事实、诬告陷害等原因致使企业和企业经营者受到错误处理的" "有关国家机关" "依法及时予以纠正"
theorem rule_eea03cf3f952_31 (f : Key → Fact) :
    evaluate check_eea03cf3f952_31 f = .opposed ↔ Opposed check_eea03cf3f952_31 f :=
  opposed_iff _ _
example : probes check_eea03cf3f952_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第二十二条（节选）　住房租赁企业单次收取租金超过三个月或者单次收取押金超过一个月租金的，应当将收取的租金、押金存入住房租赁资金监管专用账户。
条件义务
-/
def check_6d3113ccfabc_22 : Clause := .duty "住房租赁企业单次收取租金超过三个月或者单次收取押金超过一个月租金的" "" "将收取的租金、押金存入住房租赁资金监管专用账户"
theorem rule_6d3113ccfabc_22 (f : Key → Fact) :
    evaluate check_6d3113ccfabc_22 f = .opposed ↔ Opposed check_6d3113ccfabc_22 f :=
  opposed_iff _ _
example : probes check_6d3113ccfabc_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第七条（节选）　受理举报、投诉的部门和单位应当按照规定进行受理、登记、处理和回复，并为举报人保密。
并列义务
-/
def check_91bbf04d9f30_7 : Clause := .both "受理举报、投诉的部门和单位" "按照规定进行受理、登记、处理和回复" "为举报人保密"
theorem rule_91bbf04d9f30_7 (f : Key → Fact) :
    evaluate check_91bbf04d9f30_7 f = .opposed ↔ Opposed check_91bbf04d9f30_7 f :=
  opposed_iff _ _
example : probes check_91bbf04d9f30_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第九条（节选）　供水单位应当根据供水专项规划和年度建设计划新建、更新、改造公共供水设施，并向水行政主管部门报送相关情况。
并列义务
-/
def check_91bbf04d9f30_9 : Clause := .both "供水单位" "根据供水专项规划和年度建设计划新建、更新、改造公共供水设施" "向水行政主管部门报送相关情况"
theorem rule_91bbf04d9f30_9 (f : Key → Fact) :
    evaluate check_91bbf04d9f30_9 f = .opposed ↔ Opposed check_91bbf04d9f30_9 f :=
  opposed_iff _ _
example : probes check_91bbf04d9f30_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第十四条（节选）　公共供水工程未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_91bbf04d9f30_14 : Clause := .ban "公共供水工程未经验收或者验收不合格的" "" "投入使用"
theorem rule_91bbf04d9f30_14 (f : Key → Fact) :
    evaluate check_91bbf04d9f30_14 f = .opposed ↔ Opposed check_91bbf04d9f30_14 f :=
  opposed_iff _ _
example : probes check_91bbf04d9f30_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第十九条（节选）　市、区人民政府应当及时公布依法划定的饮用水水源保护区，并在饮用水水源保护区边界设立明确的地理界标、护栏围网和明显的警示标志。
并列义务
-/
def check_91bbf04d9f30_19 : Clause := .both "市、区人民政府" "及时公布依法划定的饮用水水源保护区" "在饮用水水源保护区边界设立明确的地理界标、护栏围网和明显的警示标志"
theorem rule_91bbf04d9f30_19 (f : Key → Fact) :
    evaluate check_91bbf04d9f30_19 f = .opposed ↔ Opposed check_91bbf04d9f30_19 f :=
  opposed_iff _ _
example : probes check_91bbf04d9f30_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第二十条（节选）　生态环境、水行政主管部门发现饮用水水源水质不符合国家标准的，应当立即启动应急预案。
条件义务
-/
def check_91bbf04d9f30_20 : Clause := .duty "生态环境、水行政主管部门发现饮用水水源水质不符合国家标准的" "" "立即启动应急预案"
theorem rule_91bbf04d9f30_20 (f : Key → Fact) :
    evaluate check_91bbf04d9f30_20 f = .opposed ↔ Opposed check_91bbf04d9f30_20 f :=
  opposed_iff _ _
example : probes check_91bbf04d9f30_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第二十六条（节选）　市、区人民政府应当划定公共供水管道安全保护区，并设置安全警示标志。
并列义务
-/
def check_91bbf04d9f30_26 : Clause := .both "市、区人民政府" "划定公共供水管道安全保护区" "设置安全警示标志"
theorem rule_91bbf04d9f30_26 (f : Key → Fact) :
    evaluate check_91bbf04d9f30_26 f = .opposed ↔ Opposed check_91bbf04d9f30_26 f :=
  opposed_iff _ _
example : probes check_91bbf04d9f30_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第四十四条（节选）　城市非居民用户超计划用水的，应当依法缴纳超计划用水加价水费。
条件义务
-/
def check_91bbf04d9f30_44 : Clause := .duty "城市非居民用户超计划用水的" "" "依法缴纳超计划用水加价水费"
theorem rule_91bbf04d9f30_44 (f : Key → Fact) :
    evaluate check_91bbf04d9f30_44 f = .opposed ↔ Opposed check_91bbf04d9f30_44 f :=
  opposed_iff _ _
example : probes check_91bbf04d9f30_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第十二条（节选）　街道办事处、乡镇人民政府应当建立本辖区开展全民健身活动的骨干队伍，并组织、协调辖区单位开展全民健身活动。
并列义务
-/
def check_bb68b8c52b37_12 : Clause := .both "街道办事处、乡镇人民政府" "建立本辖区开展全民健身活动的骨干队伍" "组织、协调辖区单位开展全民健身活动"
theorem rule_bb68b8c52b37_12 (f : Key → Fact) :
    evaluate check_bb68b8c52b37_12 f = .opposed ↔ Opposed check_bb68b8c52b37_12 f :=
  opposed_iff _ _
example : probes check_bb68b8c52b37_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第十九条（节选）　因城乡建设确需拆除公共体育场地设施或者改变其用途的，应当按照国家有关规定重建或者予以补偿。
条件义务
-/
def check_bb68b8c52b37_19 : Clause := .duty "因城乡建设确需拆除公共体育场地设施或者改变其用途的" "" "按照国家有关规定重建或者予以补偿"
theorem rule_bb68b8c52b37_19 (f : Key → Fact) :
    evaluate check_bb68b8c52b37_19 f = .opposed ↔ Opposed check_bb68b8c52b37_19 f :=
  opposed_iff _ _
example : probes check_bb68b8c52b37_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第二十七条（节选）　不符合强制性标准的，市、区人民政府应当制定改造计划或者将其纳入老旧小区改造计划并组织实施。
条件义务
-/
def check_44df46b30abd_27 : Clause := .duty "不符合强制性标准的" "市、区人民政府" "制定改造计划或者将其纳入老旧小区改造计划并组织实施"
theorem rule_44df46b30abd_27 (f : Key → Fact) :
    evaluate check_44df46b30abd_27 f = .opposed ↔ Opposed check_44df46b30abd_27 f :=
  opposed_iff _ _
example : probes check_44df46b30abd_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第七十二条（节选）　养老服务组织应当予以配合，并如实提供有关材料。
并列义务
-/
def check_44df46b30abd_72 : Clause := .both "养老服务组织" "予以配合" "如实提供有关材料"
theorem rule_44df46b30abd_72 (f : Key → Fact) :
    evaluate check_44df46b30abd_72 f = .opposed ↔ Opposed check_44df46b30abd_72 f :=
  opposed_iff _ _
example : probes check_44df46b30abd_72 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文节选
第五条（节选）　公民、法人和其他组织在本市建设农业机械化基础设施的，市、区人民政府应当在建设资金、土地利用等方面给予扶持。
条件义务
-/
def check_e964c7842c5b_5 : Clause := .duty "公民、法人和其他组织在本市建设农业机械化基础设施的" "市、区人民政府" "在建设资金、土地利用等方面给予扶持"
theorem rule_e964c7842c5b_5 (f : Key → Fact) :
    evaluate check_e964c7842c5b_5 f = .opposed ↔ Opposed check_e964c7842c5b_5 f :=
  opposed_iff _ _
example : probes check_e964c7842c5b_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文节选
第二十条（节选）　已报废的，不得继续使用。
条件禁止
-/
def check_e964c7842c5b_20 : Clause := .ban "已报废的" "" "继续使用"
theorem rule_e964c7842c5b_20 (f : Key → Fact) :
    evaluate check_e964c7842c5b_20 f = .opposed ↔ Opposed check_e964c7842c5b_20 f :=
  opposed_iff _ _
example : probes check_e964c7842c5b_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第十条（节选）　规划、房屋、文物等主管部门应当建立举报和投诉的受理、移送、处理、反馈机制，并及时公布处理结果。
并列义务
-/
def check_a8199ea501d2_10 : Clause := .both "规划、房屋、文物等主管部门" "建立举报和投诉的受理、移送、处理、反馈机制" "及时公布处理结果"
theorem rule_a8199ea501d2_10 (f : Key → Fact) :
    evaluate check_a8199ea501d2_10 f = .opposed ↔ Opposed check_a8199ea501d2_10 f :=
  opposed_iff _ _
example : probes check_a8199ea501d2_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第二十八条（节选）　现有的户外广告、招牌等设施不符合上述要求的，城管部门应当依法予以拆除。
条件义务
-/
def check_a8199ea501d2_28 : Clause := .duty "现有的户外广告、招牌等设施不符合上述要求的" "城管部门" "依法予以拆除"
theorem rule_a8199ea501d2_28 (f : Key → Fact) :
    evaluate check_a8199ea501d2_28 f = .opposed ↔ Opposed check_a8199ea501d2_28 f :=
  opposed_iff _ _
example : probes check_a8199ea501d2_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第十六条（节选）　在检查中发现树木生长有异常或者环境状况影响树木生长的，应当及时向古树名木行政主管部门报告。
条件义务
-/
def check_c600f3dcce7b_16 : Clause := .duty "在检查中发现树木生长有异常或者环境状况影响树木生长的" "" "及时向古树名木行政主管部门报告"
theorem rule_c600f3dcce7b_16 (f : Key → Fact) :
    evaluate check_c600f3dcce7b_16 f = .opposed ↔ Opposed check_c600f3dcce7b_16 f :=
  opposed_iff _ _
example : probes check_c600f3dcce7b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第二十一条（节选）　特定区域地质环境发生变化或者规划有重大调整的，应当及时开展补充评估。
条件义务
-/
def check_e1a445aef35f_21 : Clause := .duty "特定区域地质环境发生变化或者规划有重大调整的" "" "及时开展补充评估"
theorem rule_e1a445aef35f_21 (f : Key → Fact) :
    evaluate check_e1a445aef35f_21 f = .opposed ↔ Opposed check_e1a445aef35f_21 f :=
  opposed_iff _ _
example : probes check_e1a445aef35f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第二十三条（节选）　在山区丘陵地区开展工程建设的，应当避免切坡。
条件义务
-/
def check_e1a445aef35f_23 : Clause := .duty "在山区丘陵地区开展工程建设的" "" "避免切坡"
theorem rule_e1a445aef35f_23 (f : Key → Fact) :
    evaluate check_e1a445aef35f_23 f = .opposed ↔ Opposed check_e1a445aef35f_23 f :=
  opposed_iff _ _
example : probes check_e1a445aef35f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第二十八条（节选）　其他部门或者居（村）民委员会接到报告的，应当立即转报应急管理部门或者当地街道办事处、乡镇人民政府。
条件义务
-/
def check_e1a445aef35f_28 : Clause := .duty "其他部门或者居（村）民委员会接到报告的" "" "立即转报应急管理部门或者当地街道办事处、乡镇人民政府"
theorem rule_e1a445aef35f_28 (f : Key → Fact) :
    evaluate check_e1a445aef35f_28 f = .opposed ↔ Opposed check_e1a445aef35f_28 f :=
  opposed_iff _ _
example : probes check_e1a445aef35f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第三十条（节选）　经依法批准的城乡规划确需修改的，必须依照《中华人民共和国城乡规划法》第四章、《湖北省城乡规划条例》第二十五条至第二十八条的规定进行。
条件义务
-/
def check_052e8e0f0cf3_30 : Clause := .duty "经依法批准的城乡规划确需修改的" "" "依照《中华人民共和国城乡规划法》第四章、《湖北省城乡规划条例》第二十五条至第二十八条的规定进行"
theorem rule_052e8e0f0cf3_30 (f : Key → Fact) :
    evaluate check_052e8e0f0cf3_30 f = .opposed ↔ Opposed check_052e8e0f0cf3_30 f :=
  opposed_iff _ _
example : probes check_052e8e0f0cf3_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第四十条（节选）　期满后确需延期的，建设单位或者个人应当于期满前三十日内向核发书、证的城乡规划主管部门提出延期申请。
条件义务
-/
def check_052e8e0f0cf3_40 : Clause := .duty "期满后确需延期的" "建设单位或者个人" "于期满前三十日内向核发书、证的城乡规划主管部门提出延期申请"
theorem rule_052e8e0f0cf3_40 (f : Key → Fact) :
    evaluate check_052e8e0f0cf3_40 f = .opposed ↔ Opposed check_052e8e0f0cf3_40 f :=
  opposed_iff _ _
example : probes check_052e8e0f0cf3_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第四十七条（节选）　建设线性交通、管线工程的，建设单位应当在申请办理建设工程规划许可证时提交修建性详细规划。
条件义务
-/
def check_052e8e0f0cf3_47 : Clause := .duty "建设线性交通、管线工程的" "建设单位" "在申请办理建设工程规划许可证时提交修建性详细规划"
theorem rule_052e8e0f0cf3_47 (f : Key → Fact) :
    evaluate check_052e8e0f0cf3_47 f = .opposed ↔ Opposed check_052e8e0f0cf3_47 f :=
  opposed_iff _ _
example : probes check_052e8e0f0cf3_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第五十条（节选）　因特殊情况需在局部地段临时修建城市市政、公用设施的，应当向城乡规划主管部门申请办理临时建设工程规划许可证。
条件义务
-/
def check_052e8e0f0cf3_50 : Clause := .duty "因特殊情况需在局部地段临时修建城市市政、公用设施的" "" "向城乡规划主管部门申请办理临时建设工程规划许可证"
theorem rule_052e8e0f0cf3_50 (f : Key → Fact) :
    evaluate check_052e8e0f0cf3_50 f = .opposed ↔ Opposed check_052e8e0f0cf3_50 f :=
  opposed_iff _ _
example : probes check_052e8e0f0cf3_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第三十四条（节选）　车辆改变颜色的，应当到市公安交通管理部门办理变更登记手续。
条件义务
-/
def check_1af9c50b099a_34 : Clause := .duty "车辆改变颜色的" "" "到市公安交通管理部门办理变更登记手续"
theorem rule_1af9c50b099a_34 (f : Key → Fact) :
    evaluate check_1af9c50b099a_34 f = .opposed ↔ Opposed check_1af9c50b099a_34 f :=
  opposed_iff _ _
example : probes check_1af9c50b099a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第十七条（节选）　在公园内从事商业和文化娱乐经营服务活动的，应当报经公园管理机构同意并依法办理相关手续。
条件义务
-/
def check_2312fd1bb6b7_17 : Clause := .duty "在公园内从事商业和文化娱乐经营服务活动的" "" "报经公园管理机构同意并依法办理相关手续"
theorem rule_2312fd1bb6b7_17 (f : Key → Fact) :
    evaluate check_2312fd1bb6b7_17 f = .opposed ↔ Opposed check_2312fd1bb6b7_17 f :=
  opposed_iff _ _
example : probes check_2312fd1bb6b7_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第三十七条（节选）　发生地震等重大灾害需要进入公园避灾避险的，公园管理机构应当按照应急预案的要求及时开放防灾避险场所。
条件义务
-/
def check_2312fd1bb6b7_37 : Clause := .duty "发生地震等重大灾害需要进入公园避灾避险的" "公园管理机构" "按照应急预案的要求及时开放防灾避险场所"
theorem rule_2312fd1bb6b7_37 (f : Key → Fact) :
    evaluate check_2312fd1bb6b7_37 f = .opposed ↔ Opposed check_2312fd1bb6b7_37 f :=
  opposed_iff _ _
example : probes check_2312fd1bb6b7_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第十六条（节选）　涉及历史文化资源保护利用、生态修复、安全防护等的，应当制定专项方案。
条件义务
-/
def check_88e8154fb0b1_16 : Clause := .duty "涉及历史文化资源保护利用、生态修复、安全防护等的" "" "制定专项方案"
theorem rule_88e8154fb0b1_16 (f : Key → Fact) :
    evaluate check_88e8154fb0b1_16 f = .opposed ↔ Opposed check_88e8154fb0b1_16 f :=
  opposed_iff _ _
example : probes check_88e8154fb0b1_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第十七条（节选）　确需调整的，应当按照有关规定履行审查批准的程序。
条件义务
-/
def check_88e8154fb0b1_17 : Clause := .duty "确需调整的" "" "按照有关规定履行审查批准的程序"
theorem rule_88e8154fb0b1_17 (f : Key → Fact) :
    evaluate check_88e8154fb0b1_17 f = .opposed ↔ Opposed check_88e8154fb0b1_17 f :=
  opposed_iff _ _
example : probes check_88e8154fb0b1_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第十九条（节选）　涉及产业运营的，应当编制产业运营方案。
条件义务
-/
def check_88e8154fb0b1_19 : Clause := .duty "涉及产业运营的" "" "编制产业运营方案"
theorem rule_88e8154fb0b1_19 (f : Key → Fact) :
    evaluate check_88e8154fb0b1_19 f = .opposed ↔ Opposed check_88e8154fb0b1_19 f :=
  opposed_iff _ _
example : probes check_88e8154fb0b1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第三十九条（节选）　符合开展特殊消防设计情形的，应当按照国家有关规定执行。
条件义务
-/
def check_88e8154fb0b1_39 : Clause := .duty "符合开展特殊消防设计情形的" "" "按照国家有关规定执行"
theorem rule_88e8154fb0b1_39 (f : Key → Fact) :
    evaluate check_88e8154fb0b1_39 f = .opposed ↔ Opposed check_88e8154fb0b1_39 f :=
  opposed_iff _ _
example : probes check_88e8154fb0b1_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第十二条（节选）　试验、测试结果未达到设计要求的，不得确定为验收合格。
条件禁止
-/
def check_3bfa5491c2b0_12 : Clause := .ban "试验、测试结果未达到设计要求的" "" "确定为验收合格"
theorem rule_3bfa5491c2b0_12 (f : Key → Fact) :
    evaluate check_3bfa5491c2b0_12 f = .opposed ↔ Opposed check_3bfa5491c2b0_12 f :=
  opposed_iff _ _
example : probes check_3bfa5491c2b0_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第三十一条（节选）　管线及其附属设施破损、老化、缺失的，应当及时修复和补缺。
条件义务
-/
def check_3bfa5491c2b0_31 : Clause := .duty "管线及其附属设施破损、老化、缺失的" "" "及时修复和补缺"
theorem rule_3bfa5491c2b0_31 (f : Key → Fact) :
    evaluate check_3bfa5491c2b0_31 f = .opposed ↔ Opposed check_3bfa5491c2b0_31 f :=
  opposed_iff _ _
example : probes check_3bfa5491c2b0_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第五十一条（节选）　城市综合管理各部门查处违法行为时需要向其他部门和单位查询、复印档案等有关资料的，其他部门和单位应当提供。
条件义务
-/
def check_3af3303b7a9b_51 : Clause := .duty "城市综合管理各部门查处违法行为时需要向其他部门和单位查询、复印档案等有关资料的" "其他部门和单位" "提供"
theorem rule_3af3303b7a9b_51 (f : Key → Fact) :
    evaluate check_3af3303b7a9b_51 f = .opposed ↔ Opposed check_3af3303b7a9b_51 f :=
  opposed_iff _ _
example : probes check_3af3303b7a9b_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第四十二条（节选）　树木移栽后一年内未成活的，应当予以补植。
条件义务
-/
def check_141d63126827_42 : Clause := .duty "树木移栽后一年内未成活的" "" "予以补植"
theorem rule_141d63126827_42 (f : Key → Fact) :
    evaluate check_141d63126827_42 f = .opposed ↔ Opposed check_141d63126827_42 f :=
  opposed_iff _ _
example : probes check_141d63126827_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第五十条（节选）　市、区绿化主管部门应当定期对城市绿化的建设、保护和管理进行监督检查，并将监督检查情况向同级人民政府报告。
并列义务
-/
def check_141d63126827_50 : Clause := .both "市、区绿化主管部门" "定期对城市绿化的建设、保护和管理进行监督检查" "将监督检查情况向同级人民政府报告"
theorem rule_141d63126827_50 (f : Key → Fact) :
    evaluate check_141d63126827_50 f = .opposed ↔ Opposed check_141d63126827_50 f :=
  opposed_iff _ _
example : probes check_141d63126827_50 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第五十一条（节选）　城市管理执法部门对被许可人违反城市绿化行政许可决定的行为作出行政处罚决定的，应当将行政处罚决定书的内容以及相关信息书面告知绿化主管部门。
条件义务
-/
def check_141d63126827_51 : Clause := .duty "城市管理执法部门对被许可人违反城市绿化行政许可决定的行为作出行政处罚决定的" "" "将行政处罚决定书的内容以及相关信息书面告知绿化主管部门"
theorem rule_141d63126827_51 (f : Key → Fact) :
    evaluate check_141d63126827_51 f = .opposed ↔ Opposed check_141d63126827_51 f :=
  opposed_iff _ _
example : probes check_141d63126827_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第十七条（节选）　用水计量器具属于国家强制性检定范围的，应当按照国家法律法规的规定实施强制检定。
条件义务
-/
def check_6282b8a740fe_17 : Clause := .duty "用水计量器具属于国家强制性检定范围的" "" "按照国家法律法规的规定实施强制检定"
theorem rule_6282b8a740fe_17 (f : Key → Fact) :
    evaluate check_6282b8a740fe_17 f = .opposed ↔ Opposed check_6282b8a740fe_17 f :=
  opposed_iff _ _
example : probes check_6282b8a740fe_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第二十七条（节选）　建设项目的节约用水设施未建成或者没有达到国家规定要求的，不得投入使用。
条件禁止
-/
def check_6282b8a740fe_27 : Clause := .ban "建设项目的节约用水设施未建成或者没有达到国家规定要求的" "" "投入使用"
theorem rule_6282b8a740fe_27 (f : Key → Fact) :
    evaluate check_6282b8a740fe_27 f = .opposed ↔ Opposed check_6282b8a740fe_27 f :=
  opposed_iff _ _
example : probes check_6282b8a740fe_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第十一条（节选）　市、区人民政府宗教事务部门、管委会发现培训班违反法律、法规的，应当予以制止或者责令改正。
条件义务
-/
def check_95f689ff31a6_11 : Clause := .duty "市、区人民政府宗教事务部门、管委会发现培训班违反法律、法规的" "" "予以制止或者责令改正"
theorem rule_95f689ff31a6_11 (f : Key → Fact) :
    evaluate check_95f689ff31a6_11 f = .opposed ↔ Opposed check_95f689ff31a6_11 f :=
  opposed_iff _ _
example : probes check_95f689ff31a6_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第十五条（节选）　宗教活动场所合并、分立、终止或者变更登记内容的，应当向原登记地的区人民政府宗教事务部门或者管委会办理相应的变更登记手续。
条件义务
-/
def check_95f689ff31a6_15 : Clause := .duty "宗教活动场所合并、分立、终止或者变更登记内容的" "" "向原登记地的区人民政府宗教事务部门或者管委会办理相应的变更登记手续"
theorem rule_95f689ff31a6_15 (f : Key → Fact) :
    evaluate check_95f689ff31a6_15 f = .opposed ↔ Opposed check_95f689ff31a6_15 f :=
  opposed_iff _ _
example : probes check_95f689ff31a6_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第二十条（节选）　在宗教活动场所内设立商业服务网点、举办陈列展览、拍摄电影电视片的，应当事先征得该宗教活动场所管理组织同意。
条件义务
-/
def check_95f689ff31a6_20 : Clause := .duty "在宗教活动场所内设立商业服务网点、举办陈列展览、拍摄电影电视片的" "" "事先征得该宗教活动场所管理组织同意"
theorem rule_95f689ff31a6_20 (f : Key → Fact) :
    evaluate check_95f689ff31a6_20 f = .opposed ↔ Opposed check_95f689ff31a6_20 f :=
  opposed_iff _ _
example : probes check_95f689ff31a6_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第十七条（节选）　中小企业在创立品牌、质量管理等方面取得显著成绩的，市、区人民政府应当给予奖励。
条件义务
-/
def check_c73a0e131120_17 : Clause := .duty "中小企业在创立品牌、质量管理等方面取得显著成绩的" "市、区人民政府" "给予奖励"
theorem rule_c73a0e131120_17 (f : Key → Fact) :
    evaluate check_c73a0e131120_17 f = .opposed ↔ Opposed check_c73a0e131120_17 f :=
  opposed_iff _ _
example : probes check_c73a0e131120_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第十一条（节选）　市、区发展改革主管部门应当定期对循环经济发展规划的实施情况进行评估，并向本级人民政府报告评估结果。
并列义务
-/
def check_f13be06f7fe1_11 : Clause := .both "市、区发展改革主管部门" "定期对循环经济发展规划的实施情况进行评估" "向本级人民政府报告评估结果"
theorem rule_f13be06f7fe1_11 (f : Key → Fact) :
    evaluate check_f13be06f7fe1_11 f = .opposed ↔ Opposed check_f13be06f7fe1_11 f :=
  opposed_iff _ _
example : probes check_f13be06f7fe1_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第十五条（节选）　市人民政府应当对各区人民政府和市人民政府相关部门发展循环经济的状况进行考核，并将考核结果作为对各区人民政府、市人民政府相关部门及其负责人考核评价的内容。
并列义务
-/
def check_f13be06f7fe1_15 : Clause := .both "市人民政府" "对各区人民政府和市人民政府相关部门发展循环经济的状况进行考核" "将考核结果作为对各区人民政府、市人民政府相关部门及其负责人考核评价的内容"
theorem rule_f13be06f7fe1_15 (f : Key → Fact) :
    evaluate check_f13be06f7fe1_15 f = .opposed ↔ Opposed check_f13be06f7fe1_15 f :=
  opposed_iff _ _
example : probes check_f13be06f7fe1_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第四十二条（节选）　市、区人民政府应当将促进循环经济发展的专项资金纳入本级财政预算，并逐年增加。
并列义务
-/
def check_f13be06f7fe1_42 : Clause := .both "市、区人民政府" "将促进循环经济发展的专项资金纳入本级财政预算" "逐年增加"
theorem rule_f13be06f7fe1_42 (f : Key → Fact) :
    evaluate check_f13be06f7fe1_42 f = .opposed ↔ Opposed check_f13be06f7fe1_42 f :=
  opposed_iff _ _
example : probes check_f13be06f7fe1_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第十四条（节选）　市、区人民政府及其有关部门应当给予扶持，并按照有关规定给予优惠。
并列义务
-/
def check_40b5b63a820c_14 : Clause := .both "市、区人民政府及其有关部门" "给予扶持" "按照有关规定给予优惠"
theorem rule_40b5b63a820c_14 (f : Key → Fact) :
    evaluate check_40b5b63a820c_14 f = .opposed ↔ Opposed check_40b5b63a820c_14 f :=
  opposed_iff _ _
example : probes check_40b5b63a820c_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第九条（节选）　公安交管部门应当对举报内容及时调查处理，并将处理结果反馈给举报人。
并列义务
-/
def check_d0d85bf6baa2_9 : Clause := .both "公安交管部门" "对举报内容及时调查处理" "将处理结果反馈给举报人"
theorem rule_d0d85bf6baa2_9 (f : Key → Fact) :
    evaluate check_d0d85bf6baa2_9 f = .opposed ↔ Opposed check_d0d85bf6baa2_9 f :=
  opposed_iff _ _
example : probes check_d0d85bf6baa2_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第十四条（节选）　未经登记上牌的，不得在本市道路上行驶。
条件禁止
-/
def check_d0d85bf6baa2_14 : Clause := .ban "未经登记上牌的" "" "在本市道路上行驶"
theorem rule_d0d85bf6baa2_14 (f : Key → Fact) :
    evaluate check_d0d85bf6baa2_14 f = .opposed ↔ Opposed check_d0d85bf6baa2_14 f :=
  opposed_iff _ _
example : probes check_d0d85bf6baa2_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第二十五条（节选）　因擅自投入使用引发道路交通事故的，相关部门和建设单位应当依法承担相应的法律责任。
条件义务
-/
def check_d0d85bf6baa2_25 : Clause := .duty "因擅自投入使用引发道路交通事故的" "相关部门和建设单位" "依法承担相应的法律责任"
theorem rule_d0d85bf6baa2_25 (f : Key → Fact) :
    evaluate check_d0d85bf6baa2_25 f = .opposed ↔ Opposed check_d0d85bf6baa2_25 f :=
  opposed_iff _ _
example : probes check_d0d85bf6baa2_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第二十八条（节选）　工会及所属单位、工会经费计拨单位应当提供与被审计事项有关的真实、完整的财务会计资料和其他文件资料，并作出书面承诺。
并列义务
-/
def check_c6bac84f89d1_28 : Clause := .both "工会及所属单位、工会经费计拨单位" "提供与被审计事项有关的真实、完整的财务会计资料和其他文件资料" "作出书面承诺"
theorem rule_c6bac84f89d1_28 (f : Key → Fact) :
    evaluate check_c6bac84f89d1_28 f = .opposed ↔ Opposed check_c6bac84f89d1_28 f :=
  opposed_iff _ _
example : probes check_c6bac84f89d1_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第十一条（节选）　女职工不足十人的，应当设女职工委员。
条件义务
-/
def check_045fd4103b9f_11 : Clause := .duty "女职工不足十人的" "" "设女职工委员"
theorem rule_045fd4103b9f_11 (f : Key → Fact) :
    evaluate check_045fd4103b9f_11 f = .opposed ↔ Opposed check_045fd4103b9f_11 f :=
  opposed_iff _ _
example : probes check_045fd4103b9f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第四十二条（节选）　拒不改正的，市、区人民政府应当依法追究其行政过错责任。
条件义务
-/
def check_045fd4103b9f_42 : Clause := .duty "拒不改正的" "市、区人民政府" "依法追究其行政过错责任"
theorem rule_045fd4103b9f_42 (f : Key → Fact) :
    evaluate check_045fd4103b9f_42 f = .opposed ↔ Opposed check_045fd4103b9f_42 f :=
  opposed_iff _ _
example : probes check_045fd4103b9f_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第十二条（节选）　已经建成的，市、区人民政府应当限期予以关闭、搬迁、转产或者改造。
条件义务
-/
def check_adeab8e113c9_12 : Clause := .duty "已经建成的" "市、区人民政府" "限期予以关闭、搬迁、转产或者改造"
theorem rule_adeab8e113c9_12 (f : Key → Fact) :
    evaluate check_adeab8e113c9_12 f = .opposed ↔ Opposed check_adeab8e113c9_12 f :=
  opposed_iff _ _
example : probes check_adeab8e113c9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第三十条（节选）　生产粘土砖的企业向新型墙体材料转产的，市、区人民政府应当给予鼓励和扶持。
条件义务
-/
def check_72b048b017f6_30 : Clause := .duty "生产粘土砖的企业向新型墙体材料转产的" "市、区人民政府" "给予鼓励和扶持"
theorem rule_72b048b017f6_30 (f : Key → Fact) :
    evaluate check_72b048b017f6_30 f = .opposed ↔ Opposed check_72b048b017f6_30 f :=
  opposed_iff _ _
example : probes check_72b048b017f6_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第十六条（节选）　白蚁预防、蚁害治理的质量保证期内发生白蚁危害的，原防治单位应当免费灭治。
条件义务
-/
def check_de65460be91e_16 : Clause := .duty "白蚁预防、蚁害治理的质量保证期内发生白蚁危害的" "原防治单位" "免费灭治"
theorem rule_de65460be91e_16 (f : Key → Fact) :
    evaluate check_de65460be91e_16 f = .opposed ↔ Opposed check_de65460be91e_16 f :=
  opposed_iff _ _
example : probes check_de65460be91e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第二十八条（节选）　委托重新鉴定的，应当在鉴定单位名录中选择原鉴定单位以外的其他鉴定单位。
条件义务
-/
def check_de65460be91e_28 : Clause := .duty "委托重新鉴定的" "" "在鉴定单位名录中选择原鉴定单位以外的其他鉴定单位"
theorem rule_de65460be91e_28 (f : Key → Fact) :
    evaluate check_de65460be91e_28 f = .opposed ↔ Opposed check_de65460be91e_28 f :=
  opposed_iff _ _
example : probes check_de65460be91e_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第三十三条（节选）　房屋使用人配合排险临时迁出的，房屋安全责任人应当在房屋危险排除后及时通知使用人迁回。
条件义务
-/
def check_de65460be91e_33 : Clause := .duty "房屋使用人配合排险临时迁出的" "房屋安全责任人" "在房屋危险排除后及时通知使用人迁回"
theorem rule_de65460be91e_33 (f : Key → Fact) :
    evaluate check_de65460be91e_33 f = .opposed ↔ Opposed check_de65460be91e_33 f :=
  opposed_iff _ _
example : probes check_de65460be91e_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第三十五条（节选）　房屋主管部门应当将达到设计使用年限房屋的相关信息书面告知房屋安全责任人，并督促其及时委托房屋安全鉴定单位进行鉴定。
并列义务
-/
def check_de65460be91e_35 : Clause := .both "房屋主管部门" "将达到设计使用年限房屋的相关信息书面告知房屋安全责任人" "督促其及时委托房屋安全鉴定单位进行鉴定"
theorem rule_de65460be91e_35 (f : Key → Fact) :
    evaluate check_de65460be91e_35 f = .opposed ↔ Opposed check_de65460be91e_35 f :=
  opposed_iff _ _
example : probes check_de65460be91e_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第二十九条（节选）　违反国家有关规定情形的，不得聘用。
条件禁止
-/
def check_a361da0f0272_29 : Clause := .ban "违反国家有关规定情形的" "" "聘用"
theorem rule_a361da0f0272_29 (f : Key → Fact) :
    evaluate check_a361da0f0272_29 f = .opposed ↔ Opposed check_a361da0f0272_29 f :=
  opposed_iff _ _
example : probes check_a361da0f0272_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第十一条（节选）　技术交易涉及政府投资的科技项目适宜招标的，应当招标。
条件义务
-/
def check_95c40482375e_11 : Clause := .duty "技术交易涉及政府投资的科技项目适宜招标的" "" "招标"
theorem rule_95c40482375e_11 (f : Key → Fact) :
    evaluate check_95c40482375e_11 f = .opposed ↔ Opposed check_95c40482375e_11 f :=
  opposed_iff _ _
example : probes check_95c40482375e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第十二条（节选）　受理举报的单位和部门应当按照规定进行受理、登记、处理和回复，并为举报人保密。
并列义务
-/
def check_382b34c31b66_12 : Clause := .both "受理举报的单位和部门" "按照规定进行受理、登记、处理和回复" "为举报人保密"
theorem rule_382b34c31b66_12 (f : Key → Fact) :
    evaluate check_382b34c31b66_12 f = .opposed ↔ Opposed check_382b34c31b66_12 f :=
  opposed_iff _ _
example : probes check_382b34c31b66_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第二十一条（节选）　当事人在执法机关公告规定的期限内仍不拆除的，执法机关应当书面催告当事人限期拆除。
条件义务
-/
def check_382b34c31b66_21 : Clause := .duty "当事人在执法机关公告规定的期限内仍不拆除的" "执法机关" "书面催告当事人限期拆除"
theorem rule_382b34c31b66_21 (f : Key → Fact) :
    evaluate check_382b34c31b66_21 f = .opposed ↔ Opposed check_382b34c31b66_21 f :=
  opposed_iff _ _
example : probes check_382b34c31b66_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第二十三条（节选）　对违法建设实施查封或者强制拆除的，执法机关应当通知违法建设当事人清理违法建设内的物品。
条件义务
-/
def check_382b34c31b66_23 : Clause := .duty "对违法建设实施查封或者强制拆除的" "执法机关" "通知违法建设当事人清理违法建设内的物品"
theorem rule_382b34c31b66_23 (f : Key → Fact) :
    evaluate check_382b34c31b66_23 f = .opposed ↔ Opposed check_382b34c31b66_23 f :=
  opposed_iff _ _
example : probes check_382b34c31b66_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第十一条（节选）　审计机关应当依据招标投标和政府采购相关法律、法规规定的方式确定参与政府投资项目审计工作的社会中介机构，并加强对社会中介机构和相关专业人员的业务指导和监督。
并列义务
-/
def check_d6ecd238b10b_11 : Clause := .both "审计机关" "依据招标投标和政府采购相关法律、法规规定的方式确定参与政府投资项目审计工作的社会中介机构" "加强对社会中介机构和相关专业人员的业务指导和监督"
theorem rule_d6ecd238b10b_11 (f : Key → Fact) :
    evaluate check_d6ecd238b10b_11 f = .opposed ↔ Opposed check_d6ecd238b10b_11 f :=
  opposed_iff _ _
example : probes check_d6ecd238b10b_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第十六条（节选）　国有文物保护单位的保护管理责任人不具备修缮能力的，市、区人民政府应当给予帮助。
条件义务
-/
def check_11341d9b6433_16 : Clause := .duty "国有文物保护单位的保护管理责任人不具备修缮能力的" "市、区人民政府" "给予帮助"
theorem rule_11341d9b6433_16 (f : Key → Fact) :
    evaluate check_11341d9b6433_16 f = .opposed ↔ Opposed check_11341d9b6433_16 f :=
  opposed_iff _ _
example : probes check_11341d9b6433_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第三十二条（节选）　旅游景区（点）提高门票价格的，应当在执行前六个月向社会公布。
条件义务
-/
def check_8ae7d6606ffe_32 : Clause := .duty "旅游景区（点）提高门票价格的" "" "在执行前六个月向社会公布"
theorem rule_8ae7d6606ffe_32 (f : Key → Fact) :
    evaluate check_8ae7d6606ffe_32 f = .opposed ↔ Opposed check_8ae7d6606ffe_32 f :=
  opposed_iff _ _
example : probes check_8ae7d6606ffe_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第四十七条（节选）　旅行社需要租用客运车辆、船舶的，应当选择具有相应资质的旅游客运企业和合格的车辆、船舶。
条件义务
-/
def check_8ae7d6606ffe_47 : Clause := .duty "旅行社需要租用客运车辆、船舶的" "" "选择具有相应资质的旅游客运企业和合格的车辆、船舶"
theorem rule_8ae7d6606ffe_47 (f : Key → Fact) :
    evaluate check_8ae7d6606ffe_47 f = .opposed ↔ Opposed check_8ae7d6606ffe_47 f :=
  opposed_iff _ _
example : probes check_8ae7d6606ffe_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第十九条（节选）　学生患有心脏病、哮喘、癫痫等特定疾病或者具有过敏等特异体质的，父母或者其他监护人应当主动告知学校。
条件义务
-/
def check_486b456528a5_19 : Clause := .duty "学生患有心脏病、哮喘、癫痫等特定疾病或者具有过敏等特异体质的" "父母或者其他监护人" "主动告知学校"
theorem rule_486b456528a5_19 (f : Key → Fact) :
    evaluate check_486b456528a5_19 f = .opposed ↔ Opposed check_486b456528a5_19 f :=
  opposed_iff _ _
example : probes check_486b456528a5_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第二十一条（节选）　成活率不足百分之八十五的，不得计入年度造林完成面积。
条件禁止
-/
def check_5119c85ef7da_21 : Clause := .ban "成活率不足百分之八十五的" "" "计入年度造林完成面积"
theorem rule_5119c85ef7da_21 (f : Key → Fact) :
    evaluate check_5119c85ef7da_21 f = .opposed ↔ Opposed check_5119c85ef7da_21 f :=
  opposed_iff _ _
example : probes check_5119c85ef7da_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第三十五条（节选）　在本市林区从事木材经营、加工的，必须经所在地的区以上林业主管部门批准。
条件义务
-/
def check_5119c85ef7da_35 : Clause := .duty "在本市林区从事木材经营、加工的" "" "经所在地的区以上林业主管部门批准"
theorem rule_5119c85ef7da_35 (f : Key → Fact) :
    evaluate check_5119c85ef7da_35 f = .opposed ↔ Opposed check_5119c85ef7da_35 f :=
  opposed_iff _ _
example : probes check_5119c85ef7da_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第十三条（节选）　自然资源主管部门应当保障气象灾害防御基础设施的建设用地，并将其纳入城乡公用设施用地范围。
并列义务
-/
def check_319b0441d5e1_13 : Clause := .both "自然资源主管部门" "保障气象灾害防御基础设施的建设用地" "将其纳入城乡公用设施用地范围"
theorem rule_319b0441d5e1_13 (f : Key → Fact) :
    evaluate check_319b0441d5e1_13 f = .opposed ↔ Opposed check_319b0441d5e1_13 f :=
  opposed_iff _ _
example : probes check_319b0441d5e1_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第十九条（节选）　单位或者个人在开发建设过程中造成水土流失的，应当因地制宜采取措施加以治理。
条件义务
-/
def check_e86d94a9dbed_19 : Clause := .duty "单位或者个人在开发建设过程中造成水土流失的" "" "因地制宜采取措施加以治理"
theorem rule_e86d94a9dbed_19 (f : Key → Fact) :
    evaluate check_e86d94a9dbed_19 f = .opposed ↔ Opposed check_e86d94a9dbed_19 f :=
  opposed_iff _ _
example : probes check_e86d94a9dbed_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第二十一条（节选）　荒山、荒沟、荒丘、荒滩实行承包经营的，应当将水土流失防治的责任列入承包合同。
条件义务
-/
def check_e86d94a9dbed_21 : Clause := .duty "荒山、荒沟、荒丘、荒滩实行承包经营的" "" "将水土流失防治的责任列入承包合同"
theorem rule_e86d94a9dbed_21 (f : Key → Fact) :
    evaluate check_e86d94a9dbed_21 f = .opposed ↔ Opposed check_e86d94a9dbed_21 f :=
  opposed_iff _ _
example : probes check_e86d94a9dbed_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第十九条（节选）　取水单位或者个人取水量高于核定的取水量的，应当按照有关规定对超量部分累进收取水资源税。
条件义务
-/
def check_41e768e84e07_19 : Clause := .duty "取水单位或者个人取水量高于核定的取水量的" "" "按照有关规定对超量部分累进收取水资源税"
theorem rule_41e768e84e07_19 (f : Key → Fact) :
    evaluate check_41e768e84e07_19 f = .opposed ↔ Opposed check_41e768e84e07_19 f :=
  opposed_iff _ _
example : probes check_41e768e84e07_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第三十五条（节选）　已设置的集中式饮用水工程取水口因河床发生变化影响取水或者水质长期未能达标的，水行政主管部门应当责令设置单位调整取水口。
条件义务
-/
def check_41e768e84e07_35 : Clause := .duty "已设置的集中式饮用水工程取水口因河床发生变化影响取水或者水质长期未能达标的" "水行政主管部门" "责令设置单位调整取水口"
theorem rule_41e768e84e07_35 (f : Key → Fact) :
    evaluate check_41e768e84e07_35 f = .opposed ↔ Opposed check_41e768e84e07_35 f :=
  opposed_iff _ _
example : probes check_41e768e84e07_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第四十六条（节选）　水行政主管部门应当会同生态环境主管部门开展水资源监测评估工作，并定期统筹发布本地区上一年度水资源水质水量、开发利用等信息。
并列义务
-/
def check_41e768e84e07_46 : Clause := .both "水行政主管部门" "会同生态环境主管部门开展水资源监测评估工作" "定期统筹发布本地区上一年度水资源水质水量、开发利用等信息"
theorem rule_41e768e84e07_46 (f : Key → Fact) :
    evaluate check_41e768e84e07_46 f = .opposed ↔ Opposed check_41e768e84e07_46 f :=
  opposed_iff _ _
example : probes check_41e768e84e07_46 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第二十五条（节选）　同一案件的双方当事人均为受援人的，法律援助机构应当指派不同的法律服务机构承办。
条件义务
-/
def check_f08b8d734dc0_25 : Clause := .duty "同一案件的双方当事人均为受援人的" "法律援助机构" "指派不同的法律服务机构承办"
theorem rule_f08b8d734dc0_25 (f : Key → Fact) :
    evaluate check_f08b8d734dc0_25 f = .opposed ↔ Opposed check_f08b8d734dc0_25 f :=
  opposed_iff _ _
example : probes check_f08b8d734dc0_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第三十条（节选）　公民持法律援助机构作出的给予法律援助的决定向人民法院申请司法救助的，人民法院应当依法给予司法救助。
条件义务
-/
def check_f08b8d734dc0_30 : Clause := .duty "公民持法律援助机构作出的给予法律援助的决定向人民法院申请司法救助的" "人民法院" "依法给予司法救助"
theorem rule_f08b8d734dc0_30 (f : Key → Fact) :
    evaluate check_f08b8d734dc0_30 f = .opposed ↔ Opposed check_f08b8d734dc0_30 f :=
  opposed_iff _ _
example : probes check_f08b8d734dc0_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第三十四条（节选）　因法律援助人员故意致使受援人遭受损失的，有关机构和人员应当依法承担赔偿责任。
条件义务
-/
def check_f08b8d734dc0_34 : Clause := .duty "因法律援助人员故意致使受援人遭受损失的" "有关机构和人员" "依法承担赔偿责任"
theorem rule_f08b8d734dc0_34 (f : Key → Fact) :
    evaluate check_f08b8d734dc0_34 f = .opposed ↔ Opposed check_f08b8d734dc0_34 f :=
  opposed_iff _ _
example : probes check_f08b8d734dc0_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第二十一条（节选）　敷设、更新城市地下管线和新建、改建、扩建城市道路、桥梁、地铁、码头、航道、公路、人防等重要设施的，建设单位应当委托有相应资质的测绘单位在覆土前对地下管线和隐蔽性设施进行跟踪测量。
条件义务
-/
def check_b34aa2023799_21 : Clause := .duty "敷设、更新城市地下管线和新建、改建、扩建城市道路、桥梁、地铁、码头、航道、公路、人防等重要设施的" "建设单位" "委托有相应资质的测绘单位在覆土前对地下管线和隐蔽性设施进行跟踪测量"
theorem rule_b34aa2023799_21 (f : Key → Fact) :
    evaluate check_b34aa2023799_21 f = .opposed ↔ Opposed check_b34aa2023799_21 f :=
  opposed_iff _ _
example : probes check_b34aa2023799_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第二十九条（节选）　经国家批准来华测绘的境外组织或者个人在本市设立办事机构的，应当持国家批准文件到市测绘主管部门备案。
条件义务
-/
def check_b34aa2023799_29 : Clause := .duty "经国家批准来华测绘的境外组织或者个人在本市设立办事机构的" "" "持国家批准文件到市测绘主管部门备案"
theorem rule_b34aa2023799_29 (f : Key → Fact) :
    evaluate check_b34aa2023799_29 f = .opposed ↔ Opposed check_b34aa2023799_29 f :=
  opposed_iff _ _
example : probes check_b34aa2023799_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第四十四条（节选）　经审定的地图内容、形式发生变化的，应当重新报审。
条件义务
-/
def check_b34aa2023799_44 : Clause := .duty "经审定的地图内容、形式发生变化的" "" "重新报审"
theorem rule_b34aa2023799_44 (f : Key → Fact) :
    evaluate check_b34aa2023799_44 f = .opposed ↔ Opposed check_b34aa2023799_44 f :=
  opposed_iff _ _
example : probes check_b34aa2023799_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ab125293b
原文节选
第六条（节选）　市质量技术监督、安全生产监督管理、公安等部门应当对允许经营、携带和燃放烟花爆竹的品种、规格作出具体规定，并适时予以公布。
并列义务
-/
def check_26b473cc0db1_6 : Clause := .both "市质量技术监督、安全生产监督管理、公安等部门" "对允许经营、携带和燃放烟花爆竹的品种、规格作出具体规定" "适时予以公布"
theorem rule_26b473cc0db1_6 (f : Key → Fact) :
    evaluate check_26b473cc0db1_6 f = .opposed ↔ Opposed check_26b473cc0db1_6 f :=
  opposed_iff _ _
example : probes check_26b473cc0db1_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第二十九条（节选）　燃气器具安装维修企业应当按照技术规范的要求定期对所安装的报警（切断）装置进行上门检查，并书面告知检查结果及下次检查时间。
并列义务
-/
def check_6d4f35d209c5_29 : Clause := .both "燃气器具安装维修企业" "按照技术规范的要求定期对所安装的报警（切断）装置进行上门检查" "书面告知检查结果及下次检查时间"
theorem rule_6d4f35d209c5_29 (f : Key → Fact) :
    evaluate check_6d4f35d209c5_29 f = .opposed ↔ Opposed check_6d4f35d209c5_29 f :=
  opposed_iff _ _
example : probes check_6d4f35d209c5_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第四十八条（节选）　依法当场收缴罚款的，应当出具省财政部门统一制发的罚款收据。
条件义务
-/
def check_6d4f35d209c5_48 : Clause := .duty "依法当场收缴罚款的" "" "出具省财政部门统一制发的罚款收据"
theorem rule_6d4f35d209c5_48 (f : Key → Fact) :
    evaluate check_6d4f35d209c5_48 f = .opposed ↔ Opposed check_6d4f35d209c5_48 f :=
  opposed_iff _ _
example : probes check_6d4f35d209c5_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第三十九条（节选）　未获得卫生街道（乡镇）、卫生社区（村）或者卫生先进单位称号的，不得评为同级文明街道（乡镇）、文明社区（村）或者文明单位。
条件禁止
-/
def check_bdb807bda002_39 : Clause := .ban "未获得卫生街道（乡镇）、卫生社区（村）或者卫生先进单位称号的" "" "评为同级文明街道（乡镇）、文明社区（村）或者文明单位"
theorem rule_bdb807bda002_39 (f : Key → Fact) :
    evaluate check_bdb807bda002_39 f = .opposed ↔ Opposed check_bdb807bda002_39 f :=
  opposed_iff _ _
example : probes check_bdb807bda002_39 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第十三条（节选）　新建物业的，建设单位应当按照规定无偿配置物业服务用房。
条件义务
-/
def check_e20e554c4e88_13 : Clause := .duty "新建物业的" "建设单位" "按照规定无偿配置物业服务用房"
theorem rule_e20e554c4e88_13 (f : Key → Fact) :
    evaluate check_e20e554c4e88_13 f = .opposed ↔ Opposed check_e20e554c4e88_13 f :=
  opposed_iff _ _
example : probes check_e20e554c4e88_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第三十七条（节选）　逾期未完成的，街道办事处、乡镇人民政府应当组织召开业主大会会议完成换届选举。
条件义务
-/
def check_e20e554c4e88_37 : Clause := .duty "逾期未完成的" "街道办事处、乡镇人民政府" "组织召开业主大会会议完成换届选举"
theorem rule_e20e554c4e88_37 (f : Key → Fact) :
    evaluate check_e20e554c4e88_37 f = .opposed ↔ Opposed check_e20e554c4e88_37 f :=
  opposed_iff _ _
example : probes check_e20e554c4e88_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第五十七条（节选）　业主或者物业使用人修缮、装饰装修房屋的，应当事先向物业服务企业登记。
条件义务
-/
def check_e20e554c4e88_57 : Clause := .duty "业主或者物业使用人修缮、装饰装修房屋的" "" "事先向物业服务企业登记"
theorem rule_e20e554c4e88_57 (f : Key → Fact) :
    evaluate check_e20e554c4e88_57 f = .opposed ↔ Opposed check_e20e554c4e88_57 f :=
  opposed_iff _ _
example : probes check_e20e554c4e88_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第六十八条（节选）　维修物业、设置管线等须进入物业专有部分的，相关业主、物业使用人应当提供便利。
条件义务
-/
def check_e20e554c4e88_68 : Clause := .duty "维修物业、设置管线等须进入物业专有部分的" "相关业主、物业使用人" "提供便利"
theorem rule_e20e554c4e88_68 (f : Key → Fact) :
    evaluate check_e20e554c4e88_68 f = .opposed ↔ Opposed check_e20e554c4e88_68 f :=
  opposed_iff _ _
example : probes check_e20e554c4e88_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第四十三条（节选）　公安机关、司法行政部门应当设置专门区域收治病残强制隔离戒毒人员，并提供治疗。
并列义务
-/
def check_88dc54c14d2b_43 : Clause := .both "公安机关、司法行政部门" "设置专门区域收治病残强制隔离戒毒人员" "提供治疗"
theorem rule_88dc54c14d2b_43 (f : Key → Fact) :
    evaluate check_88dc54c14d2b_43 f = .opposed ↔ Opposed check_88dc54c14d2b_43 f :=
  opposed_iff _ _
example : probes check_88dc54c14d2b_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第四十一条（节选）　利用本市财政性资金引进国外重大技术、装备的，应当进行消化吸收和再创新。
条件义务
-/
def check_7255433f243b_41 : Clause := .duty "利用本市财政性资金引进国外重大技术、装备的" "" "进行消化吸收和再创新"
theorem rule_7255433f243b_41 (f : Key → Fact) :
    evaluate check_7255433f243b_41 f = .opposed ↔ Opposed check_7255433f243b_41 f :=
  opposed_iff _ _
example : probes check_7255433f243b_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第三十九条（节选）　因学术交流等原因需要在一定场合公开精神障碍者病情资料的，应当隐去能够识别其身份的内容。
条件义务
-/
def check_61745e5b11f8_39 : Clause := .duty "因学术交流等原因需要在一定场合公开精神障碍者病情资料的" "" "隐去能够识别其身份的内容"
theorem rule_61745e5b11f8_39 (f : Key → Fact) :
    evaluate check_61745e5b11f8_39 f = .opposed ↔ Opposed check_61745e5b11f8_39 f :=
  opposed_iff _ _
example : probes check_61745e5b11f8_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第三十五条（节选）　市、区人民政府应当定期开展学习型个人、学习型组织选树活动，并予以推介和宣传。
并列义务
-/
def check_f4d256f462ea_35 : Clause := .both "市、区人民政府" "定期开展学习型个人、学习型组织选树活动" "予以推介和宣传"
theorem rule_f4d256f462ea_35 (f : Key → Fact) :
    evaluate check_f4d256f462ea_35 f = .opposed ↔ Opposed check_f4d256f462ea_35 f :=
  opposed_iff _ _
example : probes check_f4d256f462ea_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市蔬菜农药残留监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
原文节选
第十一条（节选）　未经检测或者经检测不合格的，不得进场交易。
条件禁止
-/
def check_640f15fe7b1d_11 : Clause := .ban "未经检测或者经检测不合格的" "" "进场交易"
theorem rule_640f15fe7b1d_11 (f : Key → Fact) :
    evaluate check_640f15fe7b1d_11 f = .opposed ↔ Opposed check_640f15fe7b1d_11 f :=
  opposed_iff _ _
example : probes check_640f15fe7b1d_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第二十七条（节选）　见义勇为人员及其近亲属因见义勇为遭受人身损害或者财产损失请求法律援助的，法律援助机构应当依法提供法律援助。
条件义务
-/
def check_1de8a7f27c28_27 : Clause := .duty "见义勇为人员及其近亲属因见义勇为遭受人身损害或者财产损失请求法律援助的" "法律援助机构" "依法提供法律援助"
theorem rule_1de8a7f27c28_27 (f : Key → Fact) :
    evaluate check_1de8a7f27c28_27 f = .opposed ↔ Opposed check_1de8a7f27c28_27 f :=
  opposed_iff _ _
example : probes check_1de8a7f27c28_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第五十五条（节选）　单位或者个人发现轨道交通建设、运营安全受到危害的，应当向公安机关或者轨道交通建设、运营单位报告。
条件义务
-/
def check_172e9ad8f38b_55 : Clause := .duty "单位或者个人发现轨道交通建设、运营安全受到危害的" "" "向公安机关或者轨道交通建设、运营单位报告"
theorem rule_172e9ad8f38b_55 (f : Key → Fact) :
    evaluate check_172e9ad8f38b_55 f = .opposed ↔ Opposed check_172e9ad8f38b_55 f :=
  opposed_iff _ _
example : probes check_172e9ad8f38b_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第十一条（节选）　遗体捐献登记人要求变更登记内容或者撤销登记的，登记机构应当及时办理变更或者撤销登记手续。
条件义务
-/
def check_40e4c52f193b_11 : Clause := .duty "遗体捐献登记人要求变更登记内容或者撤销登记的" "登记机构" "及时办理变更或者撤销登记手续"
theorem rule_40e4c52f193b_11 (f : Key → Fact) :
    evaluate check_40e4c52f193b_11 f = .opposed ↔ Opposed check_40e4c52f193b_11 f :=
  opposed_iff _ _
example : probes check_40e4c52f193b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文节选
第十五条（节选）　洪水影响评价报告未经有关水行政主管部门审查批准的，建设单位不得开工建设。
条件禁止
-/
def check_2c2158b685c1_15 : Clause := .ban "洪水影响评价报告未经有关水行政主管部门审查批准的" "建设单位" "开工建设"
theorem rule_2c2158b685c1_15 (f : Key → Fact) :
    evaluate check_2c2158b685c1_15 f = .opposed ↔ Opposed check_2c2158b685c1_15 f :=
  opposed_iff _ _
example : probes check_2c2158b685c1_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第七条（节选）　市财政部门应当每半年向财政经济委员会、预算工作委员会书面报告政府债务管理情况，并报送政府债务报表。
并列义务
-/
def check_335eeeeaddca_7 : Clause := .both "市财政部门" "每半年向财政经济委员会、预算工作委员会书面报告政府债务管理情况" "报送政府债务报表"
theorem rule_335eeeeaddca_7 (f : Key → Fact) :
    evaluate check_335eeeeaddca_7 f = .opposed ↔ Opposed check_335eeeeaddca_7 f :=
  opposed_iff _ _
example : probes check_335eeeeaddca_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第二十八条（节选）　在预算执行中需要依法进行预算调整的，市财政部门应当编制市本级预算调整初步方案。
条件义务
-/
def check_335eeeeaddca_28 : Clause := .duty "在预算执行中需要依法进行预算调整的" "市财政部门" "编制市本级预算调整初步方案"
theorem rule_335eeeeaddca_28 (f : Key → Fact) :
    evaluate check_335eeeeaddca_28 f = .opposed ↔ Opposed check_335eeeeaddca_28 f :=
  opposed_iff _ _
example : probes check_335eeeeaddca_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
