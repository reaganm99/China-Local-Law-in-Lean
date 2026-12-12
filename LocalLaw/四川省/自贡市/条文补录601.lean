import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第三十四条（节选）　历史建筑修缮涉及外部造型、风貌特征、主体结构或者国土空间详细规划和保护规划强制性内容的，应当经市、县级人民政府住房城乡建设行政主管部门会同同级自然资源、文化广电旅游主管部门批准，并按照批准的内容修缮。
条件下的两项义务
-/
def check_336cf44b95eb_34 : Branch := ⟨.dd, "历史建筑修缮涉及外部造型、风貌特征、主体结构或者国土空间详细规划和保护规划强制性内容的", "", "经市、县级人民政府住房城乡建设行政主管部门会同同级自然资源、文化广电旅游主管部门批准", "按照批准的内容修缮"⟩
theorem rule_336cf44b95eb_34 (e) :
    evaluate check_336cf44b95eb_34 e = .opposed ↔ Violated check_336cf44b95eb_34 e :=
  conflict_iff _ _
example : tests check_336cf44b95eb_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第十六条（节选）　保护管理责任人发现井盐历史文化资源有安全险情时，应当立即采取必要救护措施，并向市、县级文化行政主管部门报告。
条件下的两项义务
-/
def check_15d61d2c412f_16 : Branch := ⟨.dd, "保护管理责任人发现井盐历史文化资源有安全险情时", "", "立即采取必要救护措施", "向市、县级文化行政主管部门报告"⟩
theorem rule_15d61d2c412f_16 (e) :
    evaluate check_15d61d2c412f_16 e = .opposed ↔ Violated check_15d61d2c412f_16 e :=
  conflict_iff _ _
example : tests check_15d61d2c412f_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第二十二条（节选）　未经批准的，不得开工建设。
分句条件禁止
-/
def check_15d61d2c412f_22 : Branch := ⟨.b, "未经批准的", "", "开工建设", ""⟩
theorem rule_15d61d2c412f_22 (e) :
    evaluate check_15d61d2c412f_22 e = .opposed ↔ Violated check_15d61d2c412f_22 e :=
  conflict_iff _ _
example : tests check_15d61d2c412f_22 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第二十三条（节选）　经依法批准迁移或者拆除井盐历史文化资源的，所在地县级文化行政主管部门应当组织做好测绘、登记、摄像和文字记录等资料收集工作，并纳入记录档案。
条件下的两项义务
-/
def check_15d61d2c412f_23 : Branch := ⟨.dd, "经依法批准迁移或者拆除井盐历史文化资源的", "所在地县级文化行政主管部门", "组织做好测绘、登记、摄像和文字记录等资料收集工作", "纳入记录档案"⟩
theorem rule_15d61d2c412f_23 (e) :
    evaluate check_15d61d2c412f_23 e = .opposed ↔ Violated check_15d61d2c412f_23 e :=
  conflict_iff _ _
example : tests check_15d61d2c412f_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第二十四条（节选）　井盐历史文化资源已经全部毁坏的，应当实施遗址保护，不得在原址重建。
条件下的义务与禁止
-/
def check_15d61d2c412f_24 : Branch := ⟨.db, "井盐历史文化资源已经全部毁坏的", "", "实施遗址保护", "在原址重建"⟩
theorem rule_15d61d2c412f_24 (e) :
    evaluate check_15d61d2c412f_24 e = .opposed ↔ Violated check_15d61d2c412f_24 e :=
  conflict_iff _ _
example : tests check_15d61d2c412f_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第二十六条（节选）　井盐历史文化资源符合各级文物保护单位申报条件的，应当依法申报相应级别的文物保护单位；
分句条件义务
-/
def check_15d61d2c412f_26 : Branch := ⟨.d, "井盐历史文化资源符合各级文物保护单位申报条件的", "", "依法申报相应级别的文物保护单位", ""⟩
theorem rule_15d61d2c412f_26 (e) :
    evaluate check_15d61d2c412f_26 e = .opposed ↔ Violated check_15d61d2c412f_26 e :=
  conflict_iff _ _
example : tests check_15d61d2c412f_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第二十一条（节选）　市、县（区）人民政府及其有关部门应当履行向市场主体依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行、不完全履行或者迟延履行约定义务。
义务与禁止
-/
def check_998a481e4706_21 : Branch := ⟨.db, "", "市、县（区）人民政府及其有关部门", "履行向市场主体依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行、不完全履行或者迟延履行约定义务"⟩
theorem rule_998a481e4706_21 (e) :
    evaluate check_998a481e4706_21 e = .opposed ↔ Violated check_998a481e4706_21 e :=
  conflict_iff _ _
example : tests check_998a481e4706_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第三十条（节选）　建筑起重机械、整体提升脚手架、模板等自升式架设设施的检测单位发现重大安全隐患的，应当及时书面告知使用单位排除安全隐患，并向住房城乡建设主管部门报告。
条件下的两项义务
-/
def check_873902405857_30 : Branch := ⟨.dd, "建筑起重机械、整体提升脚手架、模板等自升式架设设施的检测单位发现重大安全隐患的", "", "及时书面告知使用单位排除安全隐患", "向住房城乡建设主管部门报告"⟩
theorem rule_873902405857_30 (e) :
    evaluate check_873902405857_30 e = .opposed ↔ Violated check_873902405857_30 e :=
  conflict_iff _ _
example : tests check_873902405857_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第三十三条（节选）　在施工现场内使用、存储易燃、易爆危险品的，应当按照相关法律、法规的规定，采取相应的安全技术措施和消防措施。
分句条件义务
-/
def check_873902405857_33 : Branch := ⟨.d, "在施工现场内使用、存储易燃、易爆危险品的", "", "按照相关法律、法规的规定，采取相应的安全技术措施和消防措施", ""⟩
theorem rule_873902405857_33 (e) :
    evaluate check_873902405857_33 e = .opposed ↔ Violated check_873902405857_33 e :=
  conflict_iff _ _
example : tests check_873902405857_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第十三条（节选）　发掘恐龙化石给他人生产、生活造成损失的，发掘单位应当采取必要的补救措施，并承担相应的赔偿责任。
条件下的两项义务
-/
def check_270f8c71081a_13 : Branch := ⟨.dd, "发掘恐龙化石给他人生产、生活造成损失的", "发掘单位", "采取必要的补救措施", "承担相应的赔偿责任"⟩
theorem rule_270f8c71081a_13 (e) :
    evaluate check_270f8c71081a_13 e = .opposed ↔ Violated check_270f8c71081a_13 e :=
  conflict_iff _ _
example : tests check_270f8c71081a_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第十六条（节选）　业主代表参加业主大会会议前，应当事先书面征求其所代表的业主意见，并将经业主本人签字的书面意见在业主大会会议上如实反映。
条件下的两项义务
-/
def check_7e556fc8ed1b_16 : Branch := ⟨.dd, "业主代表参加业主大会会议前", "", "事先书面征求其所代表的业主意见", "将经业主本人签字的书面意见在业主大会会议上如实反映"⟩
theorem rule_7e556fc8ed1b_16 (e) :
    evaluate check_7e556fc8ed1b_16 e = .opposed ↔ Violated check_7e556fc8ed1b_16 e :=
  conflict_iff _ _
example : tests check_7e556fc8ed1b_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第三十九条（节选）　在物业服务区域内使用电动自行车的，应当遵守法律法规和管理规约，不得在公共门厅、疏散走道、楼梯间、安全出口停放电动自行车或者为电动自行车充电。
条件下的义务与禁止
-/
def check_7e556fc8ed1b_39 : Branch := ⟨.db, "在物业服务区域内使用电动自行车的", "", "遵守法律法规和管理规约", "在公共门厅、疏散走道、楼梯间、安全出口停放电动自行车或者为电动自行车充电"⟩
theorem rule_7e556fc8ed1b_39 (e) :
    evaluate check_7e556fc8ed1b_39 e = .opposed ↔ Violated check_7e556fc8ed1b_39 e :=
  conflict_iff _ _
example : tests check_7e556fc8ed1b_39 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
