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

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第十三条（节选）　市、区（市）、镇人民政府以及自然资源和规划主管部门组织编制国土空间规划时，应当根据中小企业发展需要，统筹安排中小企业建设用地和公共配套设施用地。
分句条件义务
-/
def check_a7b60cb15b17_13 : Branch := ⟨.d, "市、区（市）、镇人民政府以及自然资源和规划主管部门组织编制国土空间规划时", "", "根据中小企业发展需要，统筹安排中小企业建设用地和公共配套设施用地", ""⟩
theorem rule_a7b60cb15b17_13 (e) :
    evaluate check_a7b60cb15b17_13 e = .opposed ↔ Violated check_a7b60cb15b17_13 e :=
  conflict_iff _ _
example : tests check_a7b60cb15b17_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第四十七条（节选）　国家机关、事业单位和大型企业不得要求中小企业接受不合理的付款期限、方式、条件和违约责任等交易条件，不得违约拖欠中小企业的货物、工程、服务等款项。
两项禁止
-/
def check_a7b60cb15b17_47 : Branch := ⟨.bb, "", "国家机关、事业单位和大型企业", "要求中小企业接受不合理的付款期限、方式、条件和违约责任等交易条件", "违约拖欠中小企业的货物、工程、服务等款项"⟩
theorem rule_a7b60cb15b17_47 (e) :
    evaluate check_a7b60cb15b17_47 e = .opposed ↔ Violated check_a7b60cb15b17_47 e :=
  conflict_iff _ _
example : tests check_a7b60cb15b17_47 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第六条（节选）　规划主管部门、镇人民政府组织编制控制性详细规划时，应当按照教育设施专项规划，预留公办中小学校建设用地。
分句条件义务
-/
def check_ac34d7313b31_6 : Branch := ⟨.d, "规划主管部门、镇人民政府组织编制控制性详细规划时", "", "按照教育设施专项规划，预留公办中小学校建设用地", ""⟩
theorem rule_ac34d7313b31_6 (e) :
    evaluate check_ac34d7313b31_6 e = .opposed ↔ Violated check_ac34d7313b31_6 e :=
  conflict_iff _ _
example : tests check_ac34d7313b31_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第二十四条（节选）　对存在重大安全隐患的，应当及时书面报告所隶属的教育行政部门或者民办学校举办者。
分句条件义务
-/
def check_ac34d7313b31_24 : Branch := ⟨.d, "对存在重大安全隐患的", "", "及时书面报告所隶属的教育行政部门或者民办学校举办者", ""⟩
theorem rule_ac34d7313b31_24 (e) :
    evaluate check_ac34d7313b31_24 e = .opposed ↔ Violated check_ac34d7313b31_24 e :=
  conflict_iff _ _
example : tests check_ac34d7313b31_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第十二条（节选）　代表要求撤回所提建议、批评和意见的，应当以书面形式提出，办理工作即行终止。
分句条件义务
-/
def check_7c242b95790f_12 : Branch := ⟨.d, "代表要求撤回所提建议、批评和意见的", "", "以书面形式提出，办理工作即行终止", ""⟩
theorem rule_7c242b95790f_12 (e) :
    evaluate check_7c242b95790f_12 e = .opposed ↔ Violated check_7c242b95790f_12 e :=
  conflict_iff _ _
example : tests check_7c242b95790f_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第十六条（节选）　属分别办理的，应当明确各承办单位办理的内容；
分句条件义务
-/
def check_7c242b95790f_16 : Branch := ⟨.d, "属分别办理的", "", "明确各承办单位办理的内容", ""⟩
theorem rule_7c242b95790f_16 (e) :
    evaluate check_7c242b95790f_16 e = .opposed ↔ Violated check_7c242b95790f_16 e :=
  conflict_iff _ _
example : tests check_7c242b95790f_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第二十八条（节选）　面复代表时，应当由承办单位负责人面复；
分句条件义务
-/
def check_7c242b95790f_28 : Branch := ⟨.d, "面复代表时", "", "由承办单位负责人面复", ""⟩
theorem rule_7c242b95790f_28 (e) :
    evaluate check_7c242b95790f_28 e = .opposed ↔ Violated check_7c242b95790f_28 e :=
  conflict_iff _ _
example : tests check_7c242b95790f_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第十条（节选）　政府及其有关部门制定人才评价标准时，应当将同行评价、市场评价和社会评价纳入评价要素，突出用人单位等市场主体的主导地位。
分句条件义务
-/
def check_b9ee649dd88f_10 : Branch := ⟨.d, "政府及其有关部门制定人才评价标准时", "", "将同行评价、市场评价和社会评价纳入评价要素，突出用人单位等市场主体的主导地位", ""⟩
theorem rule_b9ee649dd88f_10 (e) :
    evaluate check_b9ee649dd88f_10 e = .opposed ↔ Violated check_b9ee649dd88f_10 e :=
  conflict_iff _ _
example : tests check_b9ee649dd88f_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第二十六条（节选）　逾期不整改或者整改后仍不符合条件的，应当依法撤销行政审批决定，并将相关信息纳入信用信息平台。
条件下的两项义务
-/
def check_b9ee649dd88f_26 : Branch := ⟨.dd, "逾期不整改或者整改后仍不符合条件的", "", "依法撤销行政审批决定", "将相关信息纳入信用信息平台"⟩
theorem rule_b9ee649dd88f_26 (e) :
    evaluate check_b9ee649dd88f_26 e = .opposed ↔ Violated check_b9ee649dd88f_26 e :=
  conflict_iff _ _
example : tests check_b9ee649dd88f_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第十一条（节选）　未利用循环水余热供热的，不得新建、扩建热源项目。
分句条件禁止
-/
def check_9ebeece0cf03_11 : Branch := ⟨.b, "未利用循环水余热供热的", "", "新建、扩建热源项目", ""⟩
theorem rule_9ebeece0cf03_11 (e) :
    evaluate check_9ebeece0cf03_11 e = .opposed ↔ Violated check_9ebeece0cf03_11 e :=
  conflict_iff _ _
example : tests check_9ebeece0cf03_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第十四条（节选）　属于以招标、拍卖或者挂牌方式出让国有土地使用权的，应当将上述要求纳入出让文件。
分句条件义务
-/
def check_9ebeece0cf03_14 : Branch := ⟨.d, "属于以招标、拍卖或者挂牌方式出让国有土地使用权的", "", "将上述要求纳入出让文件", ""⟩
theorem rule_9ebeece0cf03_14 (e) :
    evaluate check_9ebeece0cf03_14 e = .opposed ↔ Violated check_9ebeece0cf03_14 e :=
  conflict_iff _ _
example : tests check_9ebeece0cf03_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第九条（节选）　确需变更的，应当报原批准机关审批。
分句条件义务
-/
def check_709e18a77cb9_9 : Branch := ⟨.d, "确需变更的", "", "报原批准机关审批", ""⟩
theorem rule_709e18a77cb9_9 (e) :
    evaluate check_709e18a77cb9_9 e = .opposed ↔ Violated check_709e18a77cb9_9 e :=
  conflict_iff _ _
example : tests check_709e18a77cb9_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第十五条（节选）　不符合配建标准的，不得核发建设工程规划许可证，不得予以规划核实。
条件下的两项禁止
-/
def check_709e18a77cb9_15 : Branch := ⟨.bb, "不符合配建标准的", "", "核发建设工程规划许可证", "予以规划核实"⟩
theorem rule_709e18a77cb9_15 (e) :
    evaluate check_709e18a77cb9_15 e = .opposed ↔ Violated check_709e18a77cb9_15 e :=
  conflict_iff _ _
example : tests check_709e18a77cb9_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第十七条（节选）　既有中小学校停车场出入口在校外设置、具备安全隔离条件的，应当对校内车辆与接送学生车辆实施物理隔离改造，并依规识别有序向接送学生车辆开放。
条件下的两项义务
-/
def check_709e18a77cb9_17 : Branch := ⟨.dd, "既有中小学校停车场出入口在校外设置、具备安全隔离条件的", "", "对校内车辆与接送学生车辆实施物理隔离改造", "依规识别有序向接送学生车辆开放"⟩
theorem rule_709e18a77cb9_17 (e) :
    evaluate check_709e18a77cb9_17 e = .opposed ↔ Violated check_709e18a77cb9_17 e :=
  conflict_iff _ _
example : tests check_709e18a77cb9_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第二十七条（节选）　道路停车泊位撤除的，应当及时清除标志、标线。
分句条件义务
-/
def check_709e18a77cb9_27 : Branch := ⟨.d, "道路停车泊位撤除的", "", "及时清除标志、标线", ""⟩
theorem rule_709e18a77cb9_27 (e) :
    evaluate check_709e18a77cb9_27 e = .opposed ↔ Violated check_709e18a77cb9_27 e :=
  conflict_iff _ _
example : tests check_709e18a77cb9_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第四十九条（节选）　新建、改建、扩建停车场时，建设单位应当按照有关规定，同步配建停车场信息管理系统。
分句条件义务
-/
def check_709e18a77cb9_49 : Branch := ⟨.d, "新建、改建、扩建停车场时", "建设单位", "按照有关规定，同步配建停车场信息管理系统", ""⟩
theorem rule_709e18a77cb9_49 (e) :
    evaluate check_709e18a77cb9_49 e = .opposed ↔ Violated check_709e18a77cb9_49 e :=
  conflict_iff _ _
example : tests check_709e18a77cb9_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第三十二条（节选）　任何组织或者个人不得在健身活动中宣扬封建迷信、邪教、色情、暴力和其他违背公序良俗的内容，不得利用全民健身活动进行赌博等违法行为。
两项禁止
-/
def check_ee8c890a4a03_32 : Branch := ⟨.bb, "", "任何组织或者个人", "在健身活动中宣扬封建迷信、邪教、色情、暴力和其他违背公序良俗的内容", "利用全民健身活动进行赌博等违法行为"⟩
theorem rule_ee8c890a4a03_32 (e) :
    evaluate check_ee8c890a4a03_32 e = .opposed ↔ Violated check_ee8c890a4a03_32 e :=
  conflict_iff _ _
example : tests check_ee8c890a4a03_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第十九条（节选）　对不属于本部门职权范围的，应当及时移送有关部门处理，并将处理情况告知投诉举报人。
条件下的两项义务
-/
def check_6c7afb5ef876_19 : Branch := ⟨.dd, "对不属于本部门职权范围的", "", "及时移送有关部门处理", "将处理情况告知投诉举报人"⟩
theorem rule_6c7afb5ef876_19 (e) :
    evaluate check_6c7afb5ef876_19 e = .opposed ↔ Violated check_6c7afb5ef876_19 e :=
  conflict_iff _ _
example : tests check_6c7afb5ef876_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第七条（节选）　城乡规划部门在编制城市总体规划、控制性详细规划时，应当按照人均用地不少于0.2平方米的标准，分区分级规划设置养老服务设施。
分句条件义务
-/
def check_ad080f2d3d6f_7 : Branch := ⟨.d, "城乡规划部门在编制城市总体规划、控制性详细规划时", "", "按照人均用地不少于0.2平方米的标准，分区分级规划设置养老服务设施", ""⟩
theorem rule_ad080f2d3d6f_7 (e) :
    evaluate check_ad080f2d3d6f_7 e = .opposed ↔ Violated check_ad080f2d3d6f_7 e :=
  conflict_iff _ _
example : tests check_ad080f2d3d6f_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第十二条（节选）　任何组织和个人不得擅自改变养老服务设施建设用地用途或者养老服务设施使用性质，不得侵占、破坏养老服务设施。
两项禁止
-/
def check_ad080f2d3d6f_12 : Branch := ⟨.bb, "", "任何组织和个人", "擅自改变养老服务设施建设用地用途或者养老服务设施使用性质", "侵占、破坏养老服务设施"⟩
theorem rule_ad080f2d3d6f_12 (e) :
    evaluate check_ad080f2d3d6f_12 e = .opposed ↔ Violated check_ad080f2d3d6f_12 e :=
  conflict_iff _ _
example : tests check_ad080f2d3d6f_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第四十五条（节选）　给劳动者造成损害的，应当承担赔偿责任。
分句条件义务
-/
def check_fd76a97fb452_45 : Branch := ⟨.d, "给劳动者造成损害的", "", "承担赔偿责任", ""⟩
theorem rule_fd76a97fb452_45 (e) :
    evaluate check_fd76a97fb452_45 e = .opposed ↔ Violated check_fd76a97fb452_45 e :=
  conflict_iff _ _
example : tests check_fd76a97fb452_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第六条（节选）　商品流通市场专项规划报送审批前，编制机关应当依法将规划草案予以公告，征求有关单位、专家和公众的意见。
分句条件义务
-/
def check_6334d38d8d0a_6 : Branch := ⟨.d, "商品流通市场专项规划报送审批前", "编制机关", "依法将规划草案予以公告，征求有关单位、专家和公众的意见", ""⟩
theorem rule_6334d38d8d0a_6 (e) :
    evaluate check_6334d38d8d0a_6 e = .opposed ↔ Violated check_6334d38d8d0a_6 e :=
  conflict_iff _ _
example : tests check_6334d38d8d0a_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第十六条（节选）　商品交易市场开办者发现场内经营者进行非法经营活动的，应当及时予以纠正并向有关部门报告；
分句条件义务
-/
def check_6334d38d8d0a_16 : Branch := ⟨.d, "商品交易市场开办者发现场内经营者进行非法经营活动的", "", "及时予以纠正并向有关部门报告", ""⟩
theorem rule_6334d38d8d0a_16 (e) :
    evaluate check_6334d38d8d0a_16 e = .opposed ↔ Violated check_6334d38d8d0a_16 e :=
  conflict_iff _ _
example : tests check_6334d38d8d0a_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第三十四条（节选）　房屋征收公告发布后，房屋征收部门应当在现场公示征收工作流程、房屋征收部门和受委托的征收实施单位及其工作人员名单等，接受社会监督。
分句条件义务
-/
def check_a5073362bb07_34 : Branch := ⟨.d, "房屋征收公告发布后", "房屋征收部门", "在现场公示征收工作流程、房屋征收部门和受委托的征收实施单位及其工作人员名单等，接受社会监督", ""⟩
theorem rule_a5073362bb07_34 (e) :
    evaluate check_a5073362bb07_34 e = .opposed ↔ Violated check_a5073362bb07_34 e :=
  conflict_iff _ _
example : tests check_a5073362bb07_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第三十八条（节选）　征收期间，房屋征收部门不得改变尚未搬迁的被征收人、房屋承租人原有的供水、供电、供气、供热、交通等基本生活条件，不得拆除影响其房屋安全和正常使用的建筑物、构筑物等。
条件下的两项禁止
-/
def check_a5073362bb07_38 : Branch := ⟨.bb, "征收期间", "房屋征收部门", "改变尚未搬迁的被征收人、房屋承租人原有的供水、供电、供气、供热、交通等基本生活条件", "拆除影响其房屋安全和正常使用的建筑物、构筑物等"⟩
theorem rule_a5073362bb07_38 (e) :
    evaluate check_a5073362bb07_38 e = .opposed ↔ Violated check_a5073362bb07_38 e :=
  conflict_iff _ _
example : tests check_a5073362bb07_38 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第二十二条（节选）　建设单位未按照规划要求预留连通接口或者未对连通通道进行衔接的，自然资源和规划主管部门不得核发建设工程规划许可证，不得予以规划核实认可。
条件下的两项禁止
-/
def check_6ec6308781b3_22 : Branch := ⟨.bb, "建设单位未按照规划要求预留连通接口或者未对连通通道进行衔接的", "自然资源和规划主管部门", "核发建设工程规划许可证", "予以规划核实认可"⟩
theorem rule_6ec6308781b3_22 (e) :
    evaluate check_6ec6308781b3_22 e = .opposed ↔ Violated check_6ec6308781b3_22 e :=
  conflict_iff _ _
example : tests check_6ec6308781b3_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第二十六条（节选）　造成损害的，应当依法给予赔偿。
分句条件义务
-/
def check_6ec6308781b3_26 : Branch := ⟨.d, "造成损害的", "", "依法给予赔偿", ""⟩
theorem rule_6ec6308781b3_26 (e) :
    evaluate check_6ec6308781b3_26 e = .opposed ↔ Violated check_6ec6308781b3_26 e :=
  conflict_iff _ _
example : tests check_6ec6308781b3_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第三十一条（节选）　突发事件发生时，应当立即采取应急处置措施，并向有关部门报告。
条件下的两项义务
-/
def check_6ec6308781b3_31 : Branch := ⟨.dd, "突发事件发生时", "", "立即采取应急处置措施", "向有关部门报告"⟩
theorem rule_6ec6308781b3_31 (e) :
    evaluate check_6ec6308781b3_31 e = .opposed ↔ Violated check_6ec6308781b3_31 e :=
  conflict_iff _ _
example : tests check_6ec6308781b3_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第二十三条（节选）　因建设需要移动地名标志的，应当向该地名标志设置部门办理移动手续，建设工程竣工时按规定恢复设置。
分句条件义务
-/
def check_757790bf5f3e_23 : Branch := ⟨.d, "因建设需要移动地名标志的", "", "向该地名标志设置部门办理移动手续，建设工程竣工时按规定恢复设置", ""⟩
theorem rule_757790bf5f3e_23 (e) :
    evaluate check_757790bf5f3e_23 e = .opposed ↔ Violated check_757790bf5f3e_23 e :=
  conflict_iff _ _
example : tests check_757790bf5f3e_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第六十四条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_01de1bcc0d36_64 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_01de1bcc0d36_64 (e) :
    evaluate check_01de1bcc0d36_64 e = .opposed ↔ Violated check_01de1bcc0d36_64 e :=
  conflict_iff _ _
example : tests check_01de1bcc0d36_64 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第九条（节选）　城乡规划主管部门组织编制控制性详细规划时，应当按照地下管线综合规划以及相关专项规划，明确地下管线的控制性要求。
分句条件义务
-/
def check_73108cbece54_9 : Branch := ⟨.d, "城乡规划主管部门组织编制控制性详细规划时", "", "按照地下管线综合规划以及相关专项规划，明确地下管线的控制性要求", ""⟩
theorem rule_73108cbece54_9 (e) :
    evaluate check_73108cbece54_9 e = .opposed ↔ Violated check_73108cbece54_9 e :=
  conflict_iff _ _
example : tests check_73108cbece54_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第十条（节选）　新建、改建、扩建地下管线的，建设单位应当向城乡规划主管部门申请办理建设工程规划许可手续；
分句条件义务
-/
def check_73108cbece54_10 : Branch := ⟨.d, "新建、改建、扩建地下管线的", "建设单位", "向城乡规划主管部门申请办理建设工程规划许可手续", ""⟩
theorem rule_73108cbece54_10 (e) :
    evaluate check_73108cbece54_10 e = .opposed ↔ Violated check_73108cbece54_10 e :=
  conflict_iff _ _
example : tests check_73108cbece54_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第十三条（节选）　地下管线工程覆土前，建设单位应当委托具备相应资质的测绘单位进行竣工测量；
分句条件义务
-/
def check_73108cbece54_13 : Branch := ⟨.d, "地下管线工程覆土前", "建设单位", "委托具备相应资质的测绘单位进行竣工测量", ""⟩
theorem rule_73108cbece54_13 (e) :
    evaluate check_73108cbece54_13 e = .opposed ↔ Violated check_73108cbece54_13 e :=
  conflict_iff _ _
example : tests check_73108cbece54_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第十六条（节选）　新建、改建、扩建道路的，应当将依附于道路的地下管线同步建设；
分句条件义务
-/
def check_73108cbece54_16 : Branch := ⟨.d, "新建、改建、扩建道路的", "", "将依附于道路的地下管线同步建设", ""⟩
theorem rule_73108cbece54_16 (e) :
    evaluate check_73108cbece54_16 e = .opposed ↔ Violated check_73108cbece54_16 e :=
  conflict_iff _ _
example : tests check_73108cbece54_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第二十九条（节选）　发生地下管线事故后，应当按照预案进行抢修并向有关部门报告。
分句条件义务
-/
def check_73108cbece54_29 : Branch := ⟨.d, "发生地下管线事故后", "", "按照预案进行抢修并向有关部门报告", ""⟩
theorem rule_73108cbece54_29 (e) :
    evaluate check_73108cbece54_29 e = .opposed ↔ Violated check_73108cbece54_29 e :=
  conflict_iff _ _
example : tests check_73108cbece54_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第三十条（节选）　确需废弃的，应当征求行业主管部门意见，并报城乡规划主管部门备案。
条件下的两项义务
-/
def check_73108cbece54_30 : Branch := ⟨.dd, "确需废弃的", "", "征求行业主管部门意见", "报城乡规划主管部门备案"⟩
theorem rule_73108cbece54_30 (e) :
    evaluate check_73108cbece54_30 e = .opposed ↔ Violated check_73108cbece54_30 e :=
  conflict_iff _ _
example : tests check_73108cbece54_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第七条（节选）　需要延续的，应当在有效期届满三十日前向市城乡建设行政主管部门提出申请；
分句条件义务
-/
def check_3758a3a7b6e2_7 : Branch := ⟨.d, "需要延续的", "", "在有效期届满三十日前向市城乡建设行政主管部门提出申请", ""⟩
theorem rule_3758a3a7b6e2_7 (e) :
    evaluate check_3758a3a7b6e2_7 e = .opposed ↔ Violated check_3758a3a7b6e2_7 e :=
  conflict_iff _ _
example : tests check_3758a3a7b6e2_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第十四条（节选）　用于房地产开发项目的国有土地使用权出让或者划拨前，规划主管部门应当提出地块的位置、使用性质、开发强度等规划条件；
分句条件义务
-/
def check_3758a3a7b6e2_14 : Branch := ⟨.d, "用于房地产开发项目的国有土地使用权出让或者划拨前", "规划主管部门", "提出地块的位置、使用性质、开发强度等规划条件", ""⟩
theorem rule_3758a3a7b6e2_14 (e) :
    evaluate check_3758a3a7b6e2_14 e = .opposed ↔ Violated check_3758a3a7b6e2_14 e :=
  conflict_iff _ _
example : tests check_3758a3a7b6e2_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第三十二条（节选）　买受人委托工程质量检测机构对主体结构质量进行核验的，房地产开发企业应当予以配合。
分句条件义务
-/
def check_3758a3a7b6e2_32 : Branch := ⟨.d, "买受人委托工程质量检测机构对主体结构质量进行核验的", "房地产开发企业", "予以配合", ""⟩
theorem rule_3758a3a7b6e2_32 (e) :
    evaluate check_3758a3a7b6e2_32 e = .opposed ↔ Violated check_3758a3a7b6e2_32 e :=
  conflict_iff _ _
example : tests check_3758a3a7b6e2_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第二十九条（节选）　市政、通讯、电力、交通等公共设施建设影响城市绿化的，建设单位应当在设计、施工前，会同城市园林绿化行政主管部门或者养护责任单位确定保护绿化的措施。
分句条件义务
-/
def check_12abdb80a507_29 : Branch := ⟨.d, "市政、通讯、电力、交通等公共设施建设影响城市绿化的", "建设单位", "在设计、施工前，会同城市园林绿化行政主管部门或者养护责任单位确定保护绿化的措施", ""⟩
theorem rule_12abdb80a507_29 (e) :
    evaluate check_12abdb80a507_29 e = .opposed ↔ Violated check_12abdb80a507_29 e :=
  conflict_iff _ _
example : tests check_12abdb80a507_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第三十二条（节选）　经批准临时占用城市绿地以及迁移、砍伐树木的，施工单位应当在现场设立告示牌，注明批准机关、批准项目、批准期限、施工单位、施工负责人以及监督电话等。
分句条件义务
-/
def check_12abdb80a507_32 : Branch := ⟨.d, "经批准临时占用城市绿地以及迁移、砍伐树木的", "施工单位", "在现场设立告示牌，注明批准机关、批准项目、批准期限、施工单位、施工负责人以及监督电话等", ""⟩
theorem rule_12abdb80a507_32 (e) :
    evaluate check_12abdb80a507_32 e = .opposed ↔ Violated check_12abdb80a507_32 e :=
  conflict_iff _ _
example : tests check_12abdb80a507_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第四十条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_12abdb80a507_40 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_12abdb80a507_40 (e) :
    evaluate check_12abdb80a507_40 e = .opposed ↔ Violated check_12abdb80a507_40 e :=
  conflict_iff _ _
example : tests check_12abdb80a507_40 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第四十五条（节选）　因倒危、损毁需要更换、修复的，应当保持原有风貌特色。
分句条件义务
-/
def check_f8e0212388ad_45 : Branch := ⟨.d, "因倒危、损毁需要更换、修复的", "", "保持原有风貌特色", ""⟩
theorem rule_f8e0212388ad_45 (e) :
    evaluate check_f8e0212388ad_45 e = .opposed ↔ Violated check_f8e0212388ad_45 e :=
  conflict_iff _ _
example : tests check_f8e0212388ad_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第十一条（节选）　既有住宅的阳台未设置污水管道的，区（市）人民政府应当根据实际情况制定改造计划，逐步增设污水管道。
分句条件义务
-/
def check_4b3429cc2146_11 : Branch := ⟨.d, "既有住宅的阳台未设置污水管道的", "区（市）人民政府", "根据实际情况制定改造计划，逐步增设污水管道", ""⟩
theorem rule_4b3429cc2146_11 (e) :
    evaluate check_4b3429cc2146_11 e = .opposed ↔ Violated check_4b3429cc2146_11 e :=
  conflict_iff _ _
example : tests check_4b3429cc2146_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第十三条（节选）　未建设或者未按照排水设计方案建设连接管道等设施的，不得将建设项目投入使用。
分句条件禁止
-/
def check_4b3429cc2146_13 : Branch := ⟨.b, "未建设或者未按照排水设计方案建设连接管道等设施的", "", "将建设项目投入使用", ""⟩
theorem rule_4b3429cc2146_13 (e) :
    evaluate check_4b3429cc2146_13 e = .opposed ↔ Violated check_4b3429cc2146_13 e :=
  conflict_iff _ _
example : tests check_4b3429cc2146_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第二十一条（节选）　需要排入雨水管道的，应当按照要求采取沉砂等预处理措施。
分句条件义务
-/
def check_4b3429cc2146_21 : Branch := ⟨.d, "需要排入雨水管道的", "", "按照要求采取沉砂等预处理措施", ""⟩
theorem rule_4b3429cc2146_21 (e) :
    evaluate check_4b3429cc2146_21 e = .opposed ↔ Violated check_4b3429cc2146_21 e :=
  conflict_iff _ _
example : tests check_4b3429cc2146_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第二十二条（节选）　无法回收利用的，应当将尾水排入雨水管道，不得将尾水排入污水管道或者随意排放。
条件下的义务与禁止
-/
def check_4b3429cc2146_22 : Branch := ⟨.db, "无法回收利用的", "", "将尾水排入雨水管道", "将尾水排入污水管道或者随意排放"⟩
theorem rule_4b3429cc2146_22 (e) :
    evaluate check_4b3429cc2146_22 e = .opposed ↔ Violated check_4b3429cc2146_22 e :=
  conflict_iff _ _
example : tests check_4b3429cc2146_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第二十六条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、遗撒污泥，不得接收和处理处置无转运联单的污泥。
两项禁止
-/
def check_4b3429cc2146_26 : Branch := ⟨.bb, "", "任何单位和个人", "擅自倾倒、堆放、丢弃、遗撒污泥", "接收和处理处置无转运联单的污泥"⟩
theorem rule_4b3429cc2146_26 (e) :
    evaluate check_4b3429cc2146_26 e = .opposed ↔ Violated check_4b3429cc2146_26 e :=
  conflict_iff _ _
example : tests check_4b3429cc2146_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第六条（节选）　规划部门、镇人民政府组织编制控制性详细规划时，应当按照学前教育设施布局专项规划，预留学前教育建设用地。
分句条件义务
-/
def check_a2ace94286c2_6 : Branch := ⟨.d, "规划部门、镇人民政府组织编制控制性详细规划时", "", "按照学前教育设施布局专项规划，预留学前教育建设用地", ""⟩
theorem rule_a2ace94286c2_6 (e) :
    evaluate check_a2ace94286c2_6 e = .opposed ↔ Violated check_a2ace94286c2_6 e :=
  conflict_iff _ _
example : tests check_a2ace94286c2_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第十二条（节选）　任何单位和个人不得擅自改变依据规划建设的学前教育设施的使用性质和规模，不得侵占、破坏学前教育设施。
两项禁止
-/
def check_a2ace94286c2_12 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变依据规划建设的学前教育设施的使用性质和规模", "侵占、破坏学前教育设施"⟩
theorem rule_a2ace94286c2_12 (e) :
    evaluate check_a2ace94286c2_12 e = .opposed ↔ Violated check_a2ace94286c2_12 e :=
  conflict_iff _ _
example : tests check_a2ace94286c2_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第二十五条（节选）　幼儿申请入园的，其父母或者其他监护人应当向幼儿园出具户口簿、体检健康证明、有效预防接种证明等材料；
分句条件义务
-/
def check_a2ace94286c2_25 : Branch := ⟨.d, "幼儿申请入园的", "其父母或者其他监护人", "向幼儿园出具户口簿、体检健康证明、有效预防接种证明等材料", ""⟩
theorem rule_a2ace94286c2_25 (e) :
    evaluate check_a2ace94286c2_25 e = .opposed ↔ Violated check_a2ace94286c2_25 e :=
  conflict_iff _ _
example : tests check_a2ace94286c2_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第三十一条（节选）　幼儿园使用车辆集中接送幼儿的，应当使用按照专用校车国家标准设计和制造的幼儿专用校车，并登记接送情况。
条件下的两项义务
-/
def check_a2ace94286c2_31 : Branch := ⟨.dd, "幼儿园使用车辆集中接送幼儿的", "", "使用按照专用校车国家标准设计和制造的幼儿专用校车", "登记接送情况"⟩
theorem rule_a2ace94286c2_31 (e) :
    evaluate check_a2ace94286c2_31 e = .opposed ↔ Violated check_a2ace94286c2_31 e :=
  conflict_iff _ _
example : tests check_a2ace94286c2_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第九条（节选）　尚未组建工会的，应当听取职工代表的意见。
分句条件义务
-/
def check_95956739203e_9 : Branch := ⟨.d, "尚未组建工会的", "", "听取职工代表的意见", ""⟩
theorem rule_95956739203e_9 (e) :
    evaluate check_95956739203e_9 e = .opposed ↔ Violated check_95956739203e_9 e :=
  conflict_iff _ _
example : tests check_95956739203e_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第十六条（节选）　从业人员在一百人以下的，应当配备专职或者兼职的安全生产管理人员。
分句条件义务
-/
def check_95956739203e_16 : Branch := ⟨.d, "从业人员在一百人以下的", "", "配备专职或者兼职的安全生产管理人员", ""⟩
theorem rule_95956739203e_16 (e) :
    evaluate check_95956739203e_16 e = .opposed ↔ Violated check_95956739203e_16 e :=
  conflict_iff _ _
example : tests check_95956739203e_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第二十七条（节选）　餐饮等行业的生产经营单位使用燃气的，应当安装可燃气体报警装置，并保障其正常使用。
条件下的两项义务
-/
def check_95956739203e_27 : Branch := ⟨.dd, "餐饮等行业的生产经营单位使用燃气的", "", "安装可燃气体报警装置", "保障其正常使用"⟩
theorem rule_95956739203e_27 (e) :
    evaluate check_95956739203e_27 e = .opposed ↔ Violated check_95956739203e_27 e :=
  conflict_iff _ _
example : tests check_95956739203e_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第五十一条（节选）　负有安全生产监督管理职责的部门委托第三方机构、人员提供服务的，应当明确其服务内容和要求，并对其开展服务活动进行指导和监督。
条件下的两项义务
-/
def check_95956739203e_51 : Branch := ⟨.dd, "负有安全生产监督管理职责的部门委托第三方机构、人员提供服务的", "", "明确其服务内容和要求", "对其开展服务活动进行指导和监督"⟩
theorem rule_95956739203e_51 (e) :
    evaluate check_95956739203e_51 e = .opposed ↔ Violated check_95956739203e_51 e :=
  conflict_iff _ _
example : tests check_95956739203e_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第二十条（节选）　用人单位因企业转产、经营方式调整等原因确需裁减人员时，不得以任何理由歧视女职工，损害女职工的利益。
分句条件禁止
-/
def check_aecad8dee743_20 : Branch := ⟨.b, "用人单位因企业转产、经营方式调整等原因确需裁减人员时", "", "以任何理由歧视女职工，损害女职工的利益", ""⟩
theorem rule_aecad8dee743_20 (e) :
    evaluate check_aecad8dee743_20 e = .opposed ↔ Violated check_aecad8dee743_20 e :=
  conflict_iff _ _
example : tests check_aecad8dee743_20 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第四十二条（节选）　基层司法行政机构、居民委员会、村民委员会和当事人所在单位接到妇女遭受家庭暴力、虐待、遗弃等侵害的投诉后，应当及时制止、调解，不得拒绝、推诿。
条件下的义务与禁止
-/
def check_aecad8dee743_42 : Branch := ⟨.db, "基层司法行政机构、居民委员会、村民委员会和当事人所在单位接到妇女遭受家庭暴力、虐待、遗弃等侵害的投诉后", "", "及时制止、调解", "拒绝、推诿"⟩
theorem rule_aecad8dee743_42 (e) :
    evaluate check_aecad8dee743_42 e = .opposed ↔ Violated check_aecad8dee743_42 e :=
  conflict_iff _ _
example : tests check_aecad8dee743_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第四十三条（节选）　医疗卫生机构在诊疗活动中发现妇女因家庭暴力、虐待、性骚扰等致伤的，应当提示受害人依法维护自己的合法权益，并做好诊疗记录。
条件下的两项义务
-/
def check_aecad8dee743_43 : Branch := ⟨.dd, "医疗卫生机构在诊疗活动中发现妇女因家庭暴力、虐待、性骚扰等致伤的", "", "提示受害人依法维护自己的合法权益", "做好诊疗记录"⟩
theorem rule_aecad8dee743_43 (e) :
    evaluate check_aecad8dee743_43 e = .opposed ↔ Violated check_aecad8dee743_43 e :=
  conflict_iff _ _
example : tests check_aecad8dee743_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第四十八条（节选）　妇女联合会或者相关妇女组织应当提供咨询或者帮助，不得泄露妇女隐私或者未经妇女同意公开其个人资料。
义务与禁止
-/
def check_aecad8dee743_48 : Branch := ⟨.db, "", "妇女联合会或者相关妇女组织", "提供咨询或者帮助", "泄露妇女隐私或者未经妇女同意公开其个人资料"⟩
theorem rule_aecad8dee743_48 (e) :
    evaluate check_aecad8dee743_48 e = .opposed ↔ Violated check_aecad8dee743_48 e :=
  conflict_iff _ _
example : tests check_aecad8dee743_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第十二条（节选）　民办学校名称、层次、类别、地址变更的，应当报原审批机关批准，并到登记机关办理变更登记。
条件下的两项义务
-/
def check_05729b110018_12 : Branch := ⟨.dd, "民办学校名称、层次、类别、地址变更的", "", "报原审批机关批准", "到登记机关办理变更登记"⟩
theorem rule_05729b110018_12 (e) :
    evaluate check_05729b110018_12 e = .opposed ↔ Violated check_05729b110018_12 e :=
  conflict_iff _ _
example : tests check_05729b110018_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第十八条（节选）　民办学校与其他院校合作开展教育教学活动的，应当签订协议，并报审批机关备案。
条件下的两项义务
-/
def check_05729b110018_18 : Branch := ⟨.dd, "民办学校与其他院校合作开展教育教学活动的", "", "签订协议", "报审批机关备案"⟩
theorem rule_05729b110018_18 (e) :
    evaluate check_05729b110018_18 e = .opposed ↔ Violated check_05729b110018_18 e :=
  conflict_iff _ _
example : tests check_05729b110018_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第十六条（节选）　报销时，应当提供有效身份证件及就诊医疗机构出具的医疗用血发票、用血费用明细等材料。
分句条件义务
-/
def check_64e46ae96f62_16 : Branch := ⟨.d, "报销时", "", "提供有效身份证件及就诊医疗机构出具的医疗用血发票、用血费用明细等材料", ""⟩
theorem rule_64e46ae96f62_16 (e) :
    evaluate check_64e46ae96f62_16 e = .opposed ↔ Violated check_64e46ae96f62_16 e :=
  conflict_iff _ _
example : tests check_64e46ae96f62_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第八条（节选）　有关组织必须按时足额支付养老金，不得拖欠。
义务与禁止
-/
def check_18ac2ae92b39_8 : Branch := ⟨.db, "", "有关组织", "按时足额支付养老金", "拖欠"⟩
theorem rule_18ac2ae92b39_8 (e) :
    evaluate check_18ac2ae92b39_8 e = .opposed ↔ Violated check_18ac2ae92b39_8 e :=
  conflict_iff _ _
example : tests check_18ac2ae92b39_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第九条（节选）　社会养老保险机构应当按时足额支付养老金，不得拖欠。
义务与禁止
-/
def check_18ac2ae92b39_9 : Branch := ⟨.db, "", "社会养老保险机构", "按时足额支付养老金", "拖欠"⟩
theorem rule_18ac2ae92b39_9 (e) :
    evaluate check_18ac2ae92b39_9 e = .opposed ↔ Violated check_18ac2ae92b39_9 e :=
  conflict_iff _ _
example : tests check_18ac2ae92b39_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第二十三条（节选）　对虐待、遗弃和其他侵害老年人人身安全的行为,公安机关接到保护请求后，应当依法采取相应措施。
分句条件义务
-/
def check_18ac2ae92b39_23 : Branch := ⟨.d, "对虐待、遗弃和其他侵害老年人人身安全的行为,公安机关接到保护请求后", "", "依法采取相应措施", ""⟩
theorem rule_18ac2ae92b39_23 (e) :
    evaluate check_18ac2ae92b39_23 e = .opposed ↔ Violated check_18ac2ae92b39_23 e :=
  conflict_iff _ _
example : tests check_18ac2ae92b39_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第十一条（节选）　在编制过程中，有关部门应当书面征求崂山风景名胜区管理委员会的意见。
分句条件义务
-/
def check_2825c2053589_11 : Branch := ⟨.d, "在编制过程中", "有关部门", "书面征求崂山风景名胜区管理委员会的意见", ""⟩
theorem rule_2825c2053589_11 (e) :
    evaluate check_2825c2053589_11 e = .opposed ↔ Violated check_2825c2053589_11 e :=
  conflict_iff _ _
example : tests check_2825c2053589_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第二十三条（节选）　已经设置的，设置单位或者个人应当保持干净、整洁，并在许可期限届满后自行拆除；
条件下的两项义务
-/
def check_eabe4aa2086b_23 : Branch := ⟨.dd, "已经设置的", "设置单位或者个人", "保持干净、整洁", "在许可期限届满后自行拆除"⟩
theorem rule_eabe4aa2086b_23 (e) :
    evaluate check_eabe4aa2086b_23 e = .opposed ↔ Violated check_eabe4aa2086b_23 e :=
  conflict_iff _ _
example : tests check_eabe4aa2086b_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第五十九条（节选）　当事人不在场的，执法部门应当在事后立即通知当事人，并依法作出处理。
条件下的两项义务
-/
def check_eabe4aa2086b_59 : Branch := ⟨.dd, "当事人不在场的", "执法部门", "在事后立即通知当事人", "依法作出处理"⟩
theorem rule_eabe4aa2086b_59 (e) :
    evaluate check_eabe4aa2086b_59 e = .opposed ↔ Violated check_eabe4aa2086b_59 e :=
  conflict_iff _ _
example : tests check_eabe4aa2086b_59 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第十三条（节选）　建筑废弃物资源化利用企业不得将根据建筑废弃物资源化利用方案接收的建筑废弃物直接转让或者随意倾倒，不得以其他原料替代建筑废弃物生产再生产品。
两项禁止
-/
def check_47a0a6bebe7d_13 : Branch := ⟨.bb, "", "建筑废弃物资源化利用企业", "将根据建筑废弃物资源化利用方案接收的建筑废弃物直接转让或者随意倾倒", "以其他原料替代建筑废弃物生产再生产品"⟩
theorem rule_47a0a6bebe7d_13 (e) :
    evaluate check_47a0a6bebe7d_13 e = .opposed ↔ Violated check_47a0a6bebe7d_13 e :=
  conflict_iff _ _
example : tests check_47a0a6bebe7d_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第八条（节选）　新建房屋交付使用前，建设单位应当按照规定向购买人提交有关房屋质量保修、使用说明和房屋平面图、白蚁防治证明等材料，明确告知购买人房屋的设计使用年限、性能指标、承重结构、特殊工艺、管线走向、使用与维护保养要求、保修范围和期限等事项。
分句条件义务
-/
def check_967f3f687f43_8 : Branch := ⟨.d, "新建房屋交付使用前", "建设单位", "按照规定向购买人提交有关房屋质量保修、使用说明和房屋平面图、白蚁防治证明等材料，明确告知购买人房屋的设计使用年限、性能指标、承重结构、特殊工艺、管线走向、使用与维护保养要求、保修范围和期限等事项", ""⟩
theorem rule_967f3f687f43_8 (e) :
    evaluate check_967f3f687f43_8 e = .opposed ↔ Violated check_967f3f687f43_8 e :=
  conflict_iff _ _
example : tests check_967f3f687f43_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第十二条（节选）　未实行物业管理的，应当告知房屋所在地村（居）民委员会。
分句条件义务
-/
def check_967f3f687f43_12 : Branch := ⟨.d, "未实行物业管理的", "", "告知房屋所在地村（居）民委员会", ""⟩
theorem rule_967f3f687f43_12 (e) :
    evaluate check_967f3f687f43_12 e = .opposed ↔ Violated check_967f3f687f43_12 e :=
  conflict_iff _ _
example : tests check_967f3f687f43_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第二十七条（节选）　房屋出现险情的，房屋使用安全责任人应当立即设置明显的警示标志,并及时排除险情。
分句条件义务
-/
def check_967f3f687f43_27 : Branch := ⟨.d, "房屋出现险情的", "房屋使用安全责任人", "立即设置明显的警示标志,并及时排除险情", ""⟩
theorem rule_967f3f687f43_27 (e) :
    evaluate check_967f3f687f43_27 e = .opposed ↔ Violated check_967f3f687f43_27 e :=
  conflict_iff _ _
example : tests check_967f3f687f43_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
原文节选
第六条（节选）　行政执法机关将法定职责依法委托给具有管理公共事务职能的事业组织的，应当对其执法活动进行监督，并对其执法活动的后果承担法律责任。
条件下的两项义务
-/
def check_10df6be815cc_6 : Branch := ⟨.dd, "行政执法机关将法定职责依法委托给具有管理公共事务职能的事业组织的", "", "对其执法活动进行监督", "对其执法活动的后果承担法律责任"⟩
theorem rule_10df6be815cc_6 (e) :
    evaluate check_10df6be815cc_6 e = .opposed ↔ Violated check_10df6be815cc_6 e :=
  conflict_iff _ _
example : tests check_10df6be815cc_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第三十二条（节选）　综合督导、专项督导结束后，教育督导机构应当向本级人民政府提交督导报告，并报上一级教育督导机构备案。
条件下的两项义务
-/
def check_b1ab4f580d0f_32 : Branch := ⟨.dd, "综合督导、专项督导结束后", "教育督导机构", "向本级人民政府提交督导报告", "报上一级教育督导机构备案"⟩
theorem rule_b1ab4f580d0f_32 (e) :
    evaluate check_b1ab4f580d0f_32 e = .opposed ↔ Violated check_b1ab4f580d0f_32 e :=
  conflict_iff _ _
example : tests check_b1ab4f580d0f_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第八条（节选）　遇有前方交叉路口交通阻塞时，应当依次停在路口以外等候，不得进入路口；
条件下的义务与禁止
-/
def check_4d9f38e8a458_8 : Branch := ⟨.db, "遇有前方交叉路口交通阻塞时", "", "依次停在路口以外等候", "进入路口"⟩
theorem rule_4d9f38e8a458_8 (e) :
    evaluate check_4d9f38e8a458_8 e = .opposed ↔ Violated check_4d9f38e8a458_8 e :=
  conflict_iff _ _
example : tests check_4d9f38e8a458_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第三十二条（节选）　涉及由其他经营者实际提供服务的，应当核实其营业执照和与业务经营有关的行政许可信息，并在相关产品主页显著位置标明实际提供者的名称、经营地址、联系方式等信息。
条件下的两项义务
-/
def check_bf7935d78eee_32 : Branch := ⟨.dd, "涉及由其他经营者实际提供服务的", "", "核实其营业执照和与业务经营有关的行政许可信息", "在相关产品主页显著位置标明实际提供者的名称、经营地址、联系方式等信息"⟩
theorem rule_bf7935d78eee_32 (e) :
    evaluate check_bf7935d78eee_32 e = .opposed ↔ Violated check_bf7935d78eee_32 e :=
  conflict_iff _ _
example : tests check_bf7935d78eee_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第六十三条（节选）　决定受理的，应当在规定时限内作出处理决定，并回复投诉者；
条件下的两项义务
-/
def check_bf7935d78eee_63 : Branch := ⟨.dd, "决定受理的", "", "在规定时限内作出处理决定", "回复投诉者"⟩
theorem rule_bf7935d78eee_63 (e) :
    evaluate check_bf7935d78eee_63 e = .opposed ↔ Violated check_bf7935d78eee_63 e :=
  conflict_iff _ _
example : tests check_bf7935d78eee_63 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第六十五条（节选）　旅游区域发生突发事件或者其他可能危及旅游者人身、财产安全情形的，文化和旅游主管部门应当依据有关部门发布的通告，及时、准确发布旅游警示信息；
分句条件义务
-/
def check_bf7935d78eee_65 : Branch := ⟨.d, "旅游区域发生突发事件或者其他可能危及旅游者人身、财产安全情形的", "文化和旅游主管部门", "依据有关部门发布的通告，及时、准确发布旅游警示信息", ""⟩
theorem rule_bf7935d78eee_65 (e) :
    evaluate check_bf7935d78eee_65 e = .opposed ↔ Violated check_bf7935d78eee_65 e :=
  conflict_iff _ _
example : tests check_bf7935d78eee_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文节选
第八条（节选）　未经全国海岛保护规划确定为可利用无居民海岛的，应当维持现状；
分句条件义务
-/
def check_73d64131dfb5_8 : Branch := ⟨.d, "未经全国海岛保护规划确定为可利用无居民海岛的", "", "维持现状", ""⟩
theorem rule_73d64131dfb5_8 (e) :
    evaluate check_73d64131dfb5_8 e = .opposed ↔ Violated check_73d64131dfb5_8 e :=
  conflict_iff _ _
example : tests check_73d64131dfb5_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第三十一条（节选）　在道路上从事驾驶培训的，应当按照公安机关交通管理部门指定的区域、路线和时间进行。
分句条件义务
-/
def check_9b9ed1827e16_31 : Branch := ⟨.d, "在道路上从事驾驶培训的", "", "按照公安机关交通管理部门指定的区域、路线和时间进行", ""⟩
theorem rule_9b9ed1827e16_31 (e) :
    evaluate check_9b9ed1827e16_31 e = .opposed ↔ Violated check_9b9ed1827e16_31 e :=
  conflict_iff _ _
example : tests check_9b9ed1827e16_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第三十五条（节选）　道路运输管理机构和交通稽查机构应当按照法定的权限、程序进行监督检查，不得妨碍经营者的正常经营。
义务与禁止
-/
def check_9b9ed1827e16_35 : Branch := ⟨.db, "", "道路运输管理机构和交通稽查机构", "按照法定的权限、程序进行监督检查", "妨碍经营者的正常经营"⟩
theorem rule_9b9ed1827e16_35 (e) :
    evaluate check_9b9ed1827e16_35 e = .opposed ↔ Violated check_9b9ed1827e16_35 e :=
  conflict_iff _ _
example : tests check_9b9ed1827e16_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第十四条（节选）　在各级森林火险区内从事野营、登山、祭奠、庙会等活动的，应当遵守有关森林防火管理规定，并服从森林经营管理者的防火安全要求。
条件下的两项义务
-/
def check_2dab0be2905e_14 : Branch := ⟨.dd, "在各级森林火险区内从事野营、登山、祭奠、庙会等活动的", "", "遵守有关森林防火管理规定", "服从森林经营管理者的防火安全要求"⟩
theorem rule_2dab0be2905e_14 (e) :
    evaluate check_2dab0be2905e_14 e = .opposed ↔ Violated check_2dab0be2905e_14 e :=
  conflict_iff _ _
example : tests check_2dab0be2905e_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第二十二条（节选）　在林区成片造林的，应当同时配套建设森林防火设施。
分句条件义务
-/
def check_2dab0be2905e_22 : Branch := ⟨.d, "在林区成片造林的", "", "同时配套建设森林防火设施", ""⟩
theorem rule_2dab0be2905e_22 (e) :
    evaluate check_2dab0be2905e_22 e = .opposed ↔ Violated check_2dab0be2905e_22 e :=
  conflict_iff _ _
example : tests check_2dab0be2905e_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第二十四条（节选）　森林经营管理者发现火灾后，应当立即组织扑救，并同时报告有关部门。
条件下的两项义务
-/
def check_2dab0be2905e_24 : Branch := ⟨.dd, "森林经营管理者发现火灾后", "", "立即组织扑救", "同时报告有关部门"⟩
theorem rule_2dab0be2905e_24 (e) :
    evaluate check_2dab0be2905e_24 e = .opposed ↔ Violated check_2dab0be2905e_24 e :=
  conflict_iff _ _
example : tests check_2dab0be2905e_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第四十六条（节选）　按照比例计算的车位不足一个的，应当至少设置一个无障碍停车位。
分句条件义务
-/
def check_99d386e0fb91_46 : Branch := ⟨.d, "按照比例计算的车位不足一个的", "", "至少设置一个无障碍停车位", ""⟩
theorem rule_99d386e0fb91_46 (e) :
    evaluate check_99d386e0fb91_46 e = .opposed ↔ Violated check_99d386e0fb91_46 e :=
  conflict_iff _ _
example : tests check_99d386e0fb91_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第十五条（节选）　施工图设计文件审查机构对施工图设计文件进行审查时，应当审查其是否符合建筑节能标准；
分句条件义务
-/
def check_f571ba7bf12b_15 : Branch := ⟨.d, "施工图设计文件审查机构对施工图设计文件进行审查时", "", "审查其是否符合建筑节能标准", ""⟩
theorem rule_f571ba7bf12b_15 (e) :
    evaluate check_f571ba7bf12b_15 e = .opposed ↔ Violated check_f571ba7bf12b_15 e :=
  conflict_iff _ _
example : tests check_f571ba7bf12b_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第十七条（节选）　建筑节能各分项工程完工后，建设单位应当及时组织验收；
分句条件义务
-/
def check_f571ba7bf12b_17 : Branch := ⟨.d, "建筑节能各分项工程完工后", "建设单位", "及时组织验收", ""⟩
theorem rule_f571ba7bf12b_17 (e) :
    evaluate check_f571ba7bf12b_17 e = .opposed ↔ Violated check_f571ba7bf12b_17 e :=
  conflict_iff _ _
example : tests check_f571ba7bf12b_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第二十四条（节选）　可能发生气象灾害时，气象主管机构所属气象台站以及其他与灾害性天气监测、预报有关的单位应当增加监测时次和预报频次。
分句条件义务
-/
def check_b8060134f688_24 : Branch := ⟨.d, "可能发生气象灾害时", "气象主管机构所属气象台站以及其他与灾害性天气监测、预报有关的单位", "增加监测时次和预报频次", ""⟩
theorem rule_b8060134f688_24 (e) :
    evaluate check_b8060134f688_24 e = .opposed ↔ Violated check_b8060134f688_24 e :=
  conflict_iff _ _
example : tests check_b8060134f688_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第十二条（节选）　影响汛期防洪安全的，必须服从防汛指挥机构的紧急处理决定。
分句条件义务
-/
def check_a4849ce809c9_12 : Branch := ⟨.d, "影响汛期防洪安全的", "", "服从防汛指挥机构的紧急处理决定", ""⟩
theorem rule_a4849ce809c9_12 (e) :
    evaluate check_a4849ce809c9_12 e = .opposed ↔ Violated check_a4849ce809c9_12 e :=
  conflict_iff _ _
example : tests check_a4849ce809c9_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第十七条（节选）　建设项目在报经河道主管机关审查时，其建设单位应当提交申请书、工程设计施工方案、防洪安全影响评价报告等资料；
分句条件义务
-/
def check_a4849ce809c9_17 : Branch := ⟨.d, "建设项目在报经河道主管机关审查时", "其建设单位", "提交申请书、工程设计施工方案、防洪安全影响评价报告等资料", ""⟩
theorem rule_a4849ce809c9_17 (e) :
    evaluate check_a4849ce809c9_17 e = .opposed ↔ Violated check_a4849ce809c9_17 e :=
  conflict_iff _ _
example : tests check_a4849ce809c9_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第二十七条（节选）　因规划建设需要迁移水工程及其设施的，应当按照建设标准先建后拆，迁移费用由建设单位承担。
分句条件义务
-/
def check_a4849ce809c9_27 : Branch := ⟨.d, "因规划建设需要迁移水工程及其设施的", "", "按照建设标准先建后拆，迁移费用由建设单位承担", ""⟩
theorem rule_a4849ce809c9_27 (e) :
    evaluate check_a4849ce809c9_27 e = .opposed ↔ Violated check_a4849ce809c9_27 e :=
  conflict_iff _ _
example : tests check_a4849ce809c9_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第四十二条（节选）　申请人为单位的，应当提供营业执照、法定代表人身份证明材料；
分句条件义务
-/
def check_a4849ce809c9_42 : Branch := ⟨.d, "申请人为单位的", "", "提供营业执照、法定代表人身份证明材料", ""⟩
theorem rule_a4849ce809c9_42 (e) :
    evaluate check_a4849ce809c9_42 e = .opposed ↔ Violated check_a4849ce809c9_42 e :=
  conflict_iff _ _
example : tests check_a4849ce809c9_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第三条（节选）　有居民海岛超出上述范围的，应当划入。
分句条件义务
-/
def check_c4af96de9cfd_3 : Branch := ⟨.d, "有居民海岛超出上述范围的", "", "划入", ""⟩
theorem rule_c4af96de9cfd_3 (e) :
    evaluate check_c4af96de9cfd_3 e = .opposed ↔ Violated check_c4af96de9cfd_3 e :=
  conflict_iff _ _
example : tests check_c4af96de9cfd_3 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第十八条（节选）　海洋牧场经营者在海洋牧场海域内从事观光、垂钓、娱乐、文化、科普等休闲经营活动的，应当按照规定配备船舶、船员、码头，并采取有效措施保障临时登乘人员安全。
条件下的两项义务
-/
def check_639bd327ba7c_18 : Branch := ⟨.dd, "海洋牧场经营者在海洋牧场海域内从事观光、垂钓、娱乐、文化、科普等休闲经营活动的", "", "按照规定配备船舶、船员、码头", "采取有效措施保障临时登乘人员安全"⟩
theorem rule_639bd327ba7c_18 (e) :
    evaluate check_639bd327ba7c_18 e = .opposed ↔ Violated check_639bd327ba7c_18 e :=
  conflict_iff _ _
example : tests check_639bd327ba7c_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第九条（节选）　属于本部门职责范围的，应当依法及时处理；
分句条件义务
-/
def check_aaa49c3aa5b6_9 : Branch := ⟨.d, "属于本部门职责范围的", "", "依法及时处理", ""⟩
theorem rule_aaa49c3aa5b6_9 (e) :
    evaluate check_aaa49c3aa5b6_9 e = .opposed ↔ Violated check_aaa49c3aa5b6_9 e :=
  conflict_iff _ _
example : tests check_aaa49c3aa5b6_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第三十二条（节选）　需要向海洋倾倒区倾倒废弃物的，应当依法申领倾倒许可证，并按照规定的倾倒程序和许可证注明的期限、废弃物种类、数量等到指定区域实施倾倒。
条件下的两项义务
-/
def check_aaa49c3aa5b6_32 : Branch := ⟨.dd, "需要向海洋倾倒区倾倒废弃物的", "", "依法申领倾倒许可证", "按照规定的倾倒程序和许可证注明的期限、废弃物种类、数量等到指定区域实施倾倒"⟩
theorem rule_aaa49c3aa5b6_32 (e) :
    evaluate check_aaa49c3aa5b6_32 e = .opposed ↔ Violated check_aaa49c3aa5b6_32 e :=
  conflict_iff _ _
example : tests check_aaa49c3aa5b6_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第三十四条（节选）　任何单位和个人不得侵占、毁损、擅自拆除或者移动燃气设施，不得毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志。
两项禁止
-/
def check_802428894222_34 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁损、擅自拆除或者移动燃气设施", "毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志"⟩
theorem rule_802428894222_34 (e) :
    evaluate check_802428894222_34 e = .opposed ↔ Violated check_802428894222_34 e :=
  conflict_iff _ _
example : tests check_802428894222_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第五十六条（节选）　执法机关进入物业管理区域依法执行公务时，物业服务人应当配合，不得阻挠。
条件下的义务与禁止
-/
def check_8eaa158c8689_56 : Branch := ⟨.db, "执法机关进入物业管理区域依法执行公务时", "物业服务人", "配合", "阻挠"⟩
theorem rule_8eaa158c8689_56 (e) :
    evaluate check_8eaa158c8689_56 e = .opposed ↔ Violated check_8eaa158c8689_56 e :=
  conflict_iff _ _
example : tests check_8eaa158c8689_56 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第六十五条（节选）　造成业主损失的，应当赔偿损失。
分句条件义务
-/
def check_8eaa158c8689_65 : Branch := ⟨.d, "造成业主损失的", "", "赔偿损失", ""⟩
theorem rule_8eaa158c8689_65 (e) :
    evaluate check_8eaa158c8689_65 e = .opposed ↔ Violated check_8eaa158c8689_65 e :=
  conflict_iff _ _
example : tests check_8eaa158c8689_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第六十六条（节选）　原物业服务人不得以业主欠交物业费、对业主共同决定有异议等为由拒绝办理交接，不得以任何理由阻挠新物业服务人进场服务。
两项禁止
-/
def check_8eaa158c8689_66 : Branch := ⟨.bb, "", "原物业服务人", "以业主欠交物业费、对业主共同决定有异议等为由拒绝办理交接", "以任何理由阻挠新物业服务人进场服务"⟩
theorem rule_8eaa158c8689_66 (e) :
    evaluate check_8eaa158c8689_66 e = .opposed ↔ Violated check_8eaa158c8689_66 e :=
  conflict_iff _ _
example : tests check_8eaa158c8689_66 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1045dd8b07b3
原文节选
第十条（节选）　对不听劝阻的，应当向公安机关报告。
分句条件义务
-/
def check_927fb20ea6c5_10 : Branch := ⟨.d, "对不听劝阻的", "", "向公安机关报告", ""⟩
theorem rule_927fb20ea6c5_10 (e) :
    evaluate check_927fb20ea6c5_10 e = .opposed ↔ Violated check_927fb20ea6c5_10 e :=
  conflict_iff _ _
example : tests check_927fb20ea6c5_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第八条（节选）　动产、不动产登记机关在税务机关依法查封、扣押有关动产、不动产时，应当根据其出具的协助执行通知书予以协助；
分句条件义务
-/
def check_d320533aa587_8 : Branch := ⟨.d, "动产、不动产登记机关在税务机关依法查封、扣押有关动产、不动产时", "", "根据其出具的协助执行通知书予以协助", ""⟩
theorem rule_d320533aa587_8 (e) :
    evaluate check_d320533aa587_8 e = .opposed ↔ Violated check_d320533aa587_8 e :=
  conflict_iff _ _
example : tests check_d320533aa587_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第九条（节选）　公安机关交通管理部门办理机动车注册登记时，应当查验车辆购置税和车船税完税凭证或者免税证明；
分句条件义务
-/
def check_d320533aa587_9 : Branch := ⟨.d, "公安机关交通管理部门办理机动车注册登记时", "", "查验车辆购置税和车船税完税凭证或者免税证明", ""⟩
theorem rule_d320533aa587_9 (e) :
    evaluate check_d320533aa587_9 e = .opposed ↔ Violated check_d320533aa587_9 e :=
  conflict_iff _ _
example : tests check_d320533aa587_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第三十二条（节选）　突发事件预警信息发布后，市、区(市)人民政府及有关部门应当按照规定采取应对措施，避免或者减轻突发事件可能造成的损害。
分句条件义务
-/
def check_4cd48f082797_32 : Branch := ⟨.d, "突发事件预警信息发布后", "市、区(市)人民政府及有关部门", "按照规定采取应对措施，避免或者减轻突发事件可能造成的损害", ""⟩
theorem rule_4cd48f082797_32 (e) :
    evaluate check_4cd48f082797_32 e = .opposed ↔ Violated check_4cd48f082797_32 e :=
  conflict_iff _ _
example : tests check_4cd48f082797_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第三十六条（节选）　突发事件发生后，市、区(市)人民政府及其有关部门负责人应当按照预案要求赶赴现场或者应急指挥中心，协调指挥应急救援工作。
分句条件义务
-/
def check_4cd48f082797_36 : Branch := ⟨.d, "突发事件发生后", "市、区(市)人民政府及其有关部门负责人", "按照预案要求赶赴现场或者应急指挥中心，协调指挥应急救援工作", ""⟩
theorem rule_4cd48f082797_36 (e) :
    evaluate check_4cd48f082797_36 e = .opposed ↔ Violated check_4cd48f082797_36 e :=
  conflict_iff _ _
example : tests check_4cd48f082797_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第三十九条（节选）　因处置突发事件需要征用单位和个人的设备、设施、场地、交通工具或者其他物资的，应当依照法律规定的权限、程序等进行，并依法给予补偿。
条件下的两项义务
-/
def check_4cd48f082797_39 : Branch := ⟨.dd, "因处置突发事件需要征用单位和个人的设备、设施、场地、交通工具或者其他物资的", "", "依照法律规定的权限、程序等进行", "依法给予补偿"⟩
theorem rule_4cd48f082797_39 (e) :
    evaluate check_4cd48f082797_39 e = .opposed ↔ Violated check_4cd48f082797_39 e :=
  conflict_iff _ _
example : tests check_4cd48f082797_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第四十八条（节选）　国务院、省人民政府及其组成部门直接指令本市有关部门参与突发事件应对工作的，接收指令单位应当立即启动协助应对工作，并及时报告市人民政府。
条件下的两项义务
-/
def check_4cd48f082797_48 : Branch := ⟨.dd, "国务院、省人民政府及其组成部门直接指令本市有关部门参与突发事件应对工作的", "接收指令单位", "立即启动协助应对工作", "及时报告市人民政府"⟩
theorem rule_4cd48f082797_48 (e) :
    evaluate check_4cd48f082797_48 e = .opposed ↔ Violated check_4cd48f082797_48 e :=
  conflict_iff _ _
example : tests check_4cd48f082797_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第二十八条（节选）　开展公开募捐的，应当依法取得公开募捐资格证书、制定募捐方案报同级民政部门备案，并按照规定公开募捐信息。
条件下的两项义务
-/
def check_f178e0000861_28 : Branch := ⟨.dd, "开展公开募捐的", "", "依法取得公开募捐资格证书、制定募捐方案报同级民政部门备案", "按照规定公开募捐信息"⟩
theorem rule_f178e0000861_28 (e) :
    evaluate check_f178e0000861_28 e = .opposed ↔ Violated check_f178e0000861_28 e :=
  conflict_iff _ _
example : tests check_f178e0000861_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第三十条（节选）　确需变更捐赠人意愿或捐赠协议约定的捐赠财产用途的，应当征得捐赠人的书面同意。
分句条件义务
-/
def check_f178e0000861_30 : Branch := ⟨.d, "确需变更捐赠人意愿或捐赠协议约定的捐赠财产用途的", "", "征得捐赠人的书面同意", ""⟩
theorem rule_f178e0000861_30 (e) :
    evaluate check_f178e0000861_30 e = .opposed ↔ Violated check_f178e0000861_30 e :=
  conflict_iff _ _
example : tests check_f178e0000861_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第三十四条（节选）　市、区（市）红十字会开展公开募捐的，应当定期在民政部统一的信息平台公布公开募捐财产的收入和使用情况；
分句条件义务
-/
def check_f178e0000861_34 : Branch := ⟨.d, "市、区（市）红十字会开展公开募捐的", "", "定期在民政部统一的信息平台公布公开募捐财产的收入和使用情况", ""⟩
theorem rule_f178e0000861_34 (e) :
    evaluate check_f178e0000861_34 e = .opposed ↔ Violated check_f178e0000861_34 e :=
  conflict_iff _ _
example : tests check_f178e0000861_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第二十二条（节选）　任何组织和个人不得改变胶州湾内自然岸线的属性，不得破坏胶州湾自然岸线保护范围内的礁石、滩涂、湿地以及其他自然地貌和景观。
两项禁止
-/
def check_d42550b1628a_22 : Branch := ⟨.bb, "", "任何组织和个人", "改变胶州湾内自然岸线的属性", "破坏胶州湾自然岸线保护范围内的礁石、滩涂、湿地以及其他自然地貌和景观"⟩
theorem rule_d42550b1628a_22 (e) :
    evaluate check_d42550b1628a_22 e = .opposed ↔ Violated check_d42550b1628a_22 e :=
  conflict_iff _ _
example : tests check_d42550b1628a_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第三十三条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
条件下的两项义务
-/
def check_d42550b1628a_33 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_d42550b1628a_33 (e) :
    evaluate check_d42550b1628a_33 e = .opposed ↔ Violated check_d42550b1628a_33 e :=
  conflict_iff _ _
example : tests check_d42550b1628a_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第九条（节选）　确需变更的，应当按照原审批程序报批。
分句条件义务
-/
def check_b80a31a8a63a_9 : Branch := ⟨.d, "确需变更的", "", "按照原审批程序报批", ""⟩
theorem rule_b80a31a8a63a_9 (e) :
    evaluate check_b80a31a8a63a_9 e = .opposed ↔ Violated check_b80a31a8a63a_9 e :=
  conflict_iff _ _
example : tests check_b80a31a8a63a_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第十三条（节选）　造成损害的，应当依法承担民事责任。
分句条件义务
-/
def check_b80a31a8a63a_13 : Branch := ⟨.d, "造成损害的", "", "依法承担民事责任", ""⟩
theorem rule_b80a31a8a63a_13 (e) :
    evaluate check_b80a31a8a63a_13 e = .opposed ↔ Violated check_b80a31a8a63a_13 e :=
  conflict_iff _ _
example : tests check_b80a31a8a63a_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第十六条（节选）　轨道交通建设需要迁移管线的，管线产权单位应当按照轨道交通管理机构要求的期限完成管线迁移，所需费用由轨道交通经营单位承担。
分句条件义务
-/
def check_b80a31a8a63a_16 : Branch := ⟨.d, "轨道交通建设需要迁移管线的", "管线产权单位", "按照轨道交通管理机构要求的期限完成管线迁移，所需费用由轨道交通经营单位承担", ""⟩
theorem rule_b80a31a8a63a_16 (e) :
    evaluate check_b80a31a8a63a_16 e = .opposed ↔ Violated check_b80a31a8a63a_16 e :=
  conflict_iff _ _
example : tests check_b80a31a8a63a_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第二十一条（节选）　轨道交通经营单位应当公示线路代码、行驶路线、票价、首末班车行车时刻、列车运行状况提示、换乘指示和投诉电话，应当在车厢内通过广播和电子显示屏等播报站名。
两项明确义务
-/
def check_b80a31a8a63a_21 : Branch := ⟨.dd, "", "轨道交通经营单位", "公示线路代码、行驶路线、票价、首末班车行车时刻、列车运行状况提示、换乘指示和投诉电话", "在车厢内通过广播和电子显示屏等播报站名"⟩
theorem rule_b80a31a8a63a_21 (e) :
    evaluate check_b80a31a8a63a_21 e = .opposed ↔ Violated check_b80a31a8a63a_21 e :=
  conflict_iff _ _
example : tests check_b80a31a8a63a_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第二十四条（节选）　乘客超程乘车的，应当补交超程部分票款；
分句条件义务
-/
def check_b80a31a8a63a_24 : Branch := ⟨.d, "乘客超程乘车的", "", "补交超程部分票款", ""⟩
theorem rule_b80a31a8a63a_24 (e) :
    evaluate check_b80a31a8a63a_24 e = .opposed ↔ Violated check_b80a31a8a63a_24 e :=
  conflict_iff _ _
example : tests check_b80a31a8a63a_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第三十七条（节选）　保护区内出现危及轨道交通运营安全情形的，轨道交通经营单位应当告知相关单位和人员进行整改；
分句条件义务
-/
def check_b80a31a8a63a_37 : Branch := ⟨.d, "保护区内出现危及轨道交通运营安全情形的", "轨道交通经营单位", "告知相关单位和人员进行整改", ""⟩
theorem rule_b80a31a8a63a_37 (e) :
    evaluate check_b80a31a8a63a_37 e = .opposed ↔ Violated check_b80a31a8a63a_37 e :=
  conflict_iff _ _
example : tests check_b80a31a8a63a_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第五十七条（节选）　造成轨道交通设施设备损坏的，应当依法承担民事赔偿责任。
分句条件义务
-/
def check_b80a31a8a63a_57 : Branch := ⟨.d, "造成轨道交通设施设备损坏的", "", "依法承担民事赔偿责任", ""⟩
theorem rule_b80a31a8a63a_57 (e) :
    evaluate check_b80a31a8a63a_57 e = .opposed ↔ Violated check_b80a31a8a63a_57 e :=
  conflict_iff _ _
example : tests check_b80a31a8a63a_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第十七条（节选）　房地产经纪机构受托提供经纪服务时，应当查看建筑物权属证书或者文件；
分句条件义务
-/
def check_c24146af72c0_17 : Branch := ⟨.d, "房地产经纪机构受托提供经纪服务时", "", "查看建筑物权属证书或者文件", ""⟩
theorem rule_c24146af72c0_17 (e) :
    evaluate check_c24146af72c0_17 e = .opposed ↔ Violated check_c24146af72c0_17 e :=
  conflict_iff _ _
example : tests check_c24146af72c0_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第三十条（节选）　查处机关实施强制拆除的，应当提前通知当事人到场，并给予适当时间清理违法建筑物内的有关物品。
条件下的两项义务
-/
def check_c24146af72c0_30 : Branch := ⟨.dd, "查处机关实施强制拆除的", "", "提前通知当事人到场", "给予适当时间清理违法建筑物内的有关物品"⟩
theorem rule_c24146af72c0_30 (e) :
    evaluate check_c24146af72c0_30 e = .opposed ↔ Violated check_c24146af72c0_30 e :=
  conflict_iff _ _
example : tests check_c24146af72c0_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第二十五条（节选）　市人民代表大会批准预算后，市人民政府财政部门应当依法及时批复市级各部门的预算和向下级政府下达转移支付预算，并抄送市人民代表大会财政经济委员会、市人民代表大会常务委员会预算工作机构。
条件下的两项义务
-/
def check_b6efe121ab1a_25 : Branch := ⟨.dd, "市人民代表大会批准预算后", "市人民政府财政部门", "依法及时批复市级各部门的预算和向下级政府下达转移支付预算", "抄送市人民代表大会财政经济委员会、市人民代表大会常务委员会预算工作机构"⟩
theorem rule_b6efe121ab1a_25 (e) :
    evaluate check_b6efe121ab1a_25 e = .opposed ↔ Violated check_b6efe121ab1a_25 e :=
  conflict_iff _ _
example : tests check_b6efe121ab1a_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第十条（节选）　预算部门在编报年度预算时，应当根据本部门职能以及事业发展规划，按照财政部门的规定编报部门整体支出、项目支出的绩效目标和绩效说明。
分句条件义务
-/
def check_a4cb8e30f921_10 : Branch := ⟨.d, "预算部门在编报年度预算时", "", "根据本部门职能以及事业发展规划，按照财政部门的规定编报部门整体支出、项目支出的绩效目标和绩效说明", ""⟩
theorem rule_a4cb8e30f921_10 (e) :
    evaluate check_a4cb8e30f921_10 e = .opposed ↔ Violated check_a4cb8e30f921_10 e :=
  conflict_iff _ _
example : tests check_a4cb8e30f921_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第十八条（节选）　当预算执行绩效与绩效目标发生偏离时，预算部门应当及时采取措施予以纠正，并报财政部门备案。
条件下的两项义务
-/
def check_a4cb8e30f921_18 : Branch := ⟨.dd, "当预算执行绩效与绩效目标发生偏离时", "预算部门", "及时采取措施予以纠正", "报财政部门备案"⟩
theorem rule_a4cb8e30f921_18 (e) :
    evaluate check_a4cb8e30f921_18 e = .opposed ↔ Violated check_a4cb8e30f921_18 e :=
  conflict_iff _ _
example : tests check_a4cb8e30f921_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第三十八条（节选）　饮用水水源受到污染可能威胁供水安全的，生态环境主管部门应当责令有关企业事业单位和其他生产经营者采取停止排放污染物等措施，并通报饮用水供水单位和水务、卫生健康等部门；
条件下的两项义务
-/
def check_018cd44129b4_38 : Branch := ⟨.dd, "饮用水水源受到污染可能威胁供水安全的", "生态环境主管部门", "责令有关企业事业单位和其他生产经营者采取停止排放污染物等措施", "通报饮用水供水单位和水务、卫生健康等部门"⟩
theorem rule_018cd44129b4_38 (e) :
    evaluate check_018cd44129b4_38 e = .opposed ↔ Violated check_018cd44129b4_38 e :=
  conflict_iff _ _
example : tests check_018cd44129b4_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
