import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第四条（节选）　企业在技术创新决策、研发投入、研发活动组织、成果转化等方面享有自主权。
指定主体实际经办的核对
-/
def check_7f143edc13b5_4 : Rule :=
  ⟨"企业", "企业", "在技术创新决策、研发投入、研发活动组织、成果转化等方面享有自主权", .routine⟩
theorem rule_7f143edc13b5_4 (e : Evidence) :
    completed check_7f143edc13b5_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_7f143edc13b5_4.scope = .yes ∧
    e.identity check_7f143edc13b5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7f143edc13b5_4.office check_7f143edc13b5_4.task = .yes ∧
    e.recorded check_7f143edc13b5_4.office check_7f143edc13b5_4.task = .yes ∧ routeCheck check_7f143edc13b5_4.route e = .yes :=
  completed_iff check_7f143edc13b5_4 e
example : tests check_7f143edc13b5_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第七条（节选）　城市地下管线产权单位和由政府投资建设的城市地下管线管理使用单位（以下统称城市地下管线权属单位），负责所属城市地下管线的日常管理和维护，确保管线安全运行。
指定主体实际经办的核对
-/
def check_18369956bb4f_7 : Rule :=
  ⟨"城市地下管线产权单位和由", "政府", "投资建设的城市地下管线管理使用单位（以下统称城市地下管线权属单位），负责所属城市地下管线的日常管理和维护，确保管线安全运行", .routine⟩
theorem rule_18369956bb4f_7 (e : Evidence) :
    completed check_18369956bb4f_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_18369956bb4f_7.scope = .yes ∧
    e.identity check_18369956bb4f_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_18369956bb4f_7.office check_18369956bb4f_7.task = .yes ∧
    e.recorded check_18369956bb4f_7.office check_18369956bb4f_7.task = .yes ∧ routeCheck check_18369956bb4f_7.route e = .yes :=
  completed_iff check_18369956bb4f_7 e
example : tests check_18369956bb4f_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第五条（节选）　乡（镇）人民政府和街道办事处在县（市、区）人民政府的指导下，根据本地区的实际，组织开展大气污染防治工作。
指定主体实际经办的核对
-/
def check_72943cdb3206_5 : Rule :=
  ⟨"乡（镇）人民政府和街道办事处", "乡（镇）人民政府和街道办事处", "在县（市、区）人民政府的指导下，根据本地区的实际，组织开展大气污染防治工作", .routine⟩
theorem rule_72943cdb3206_5 (e : Evidence) :
    completed check_72943cdb3206_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_72943cdb3206_5.scope = .yes ∧
    e.identity check_72943cdb3206_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_72943cdb3206_5.office check_72943cdb3206_5.task = .yes ∧
    e.recorded check_72943cdb3206_5.office check_72943cdb3206_5.task = .yes ∧ routeCheck check_72943cdb3206_5.route e = .yes :=
  completed_iff check_72943cdb3206_5 e
example : tests check_72943cdb3206_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第二条（节选）　居民委员会在不设区的市、市辖区人民政府或者它的派出机关的指导、支持和帮助下开展工作。
指定主体实际经办的核对
-/
def check_a2f8cfbacd3c_2 : Rule :=
  ⟨"居民委员会", "居民委员会", "在不设区的市、市辖区人民政府或者它的派出机关的指导、支持和帮助下开展工作", .routine⟩
theorem rule_a2f8cfbacd3c_2 (e : Evidence) :
    completed check_a2f8cfbacd3c_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_a2f8cfbacd3c_2.scope = .yes ∧
    e.identity check_a2f8cfbacd3c_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a2f8cfbacd3c_2.office check_a2f8cfbacd3c_2.task = .yes ∧
    e.recorded check_a2f8cfbacd3c_2.office check_a2f8cfbacd3c_2.task = .yes ∧ routeCheck check_a2f8cfbacd3c_2.route e = .yes :=
  completed_iff check_a2f8cfbacd3c_2 e
example : tests check_a2f8cfbacd3c_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第八条（节选）　选举办法由不设区的市、市辖区人民政府或者上一级人民政府制定。
指定主体实际经办的核对
-/
def check_a2f8cfbacd3c_8 : Rule :=
  ⟨"选举办法由", "不设区的市、市辖区人民政府或者上一级人民政府", "制定", .routine⟩
theorem rule_a2f8cfbacd3c_8 (e : Evidence) :
    completed check_a2f8cfbacd3c_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_a2f8cfbacd3c_8.scope = .yes ∧
    e.identity check_a2f8cfbacd3c_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a2f8cfbacd3c_8.office check_a2f8cfbacd3c_8.task = .yes ∧
    e.recorded check_a2f8cfbacd3c_8.office check_a2f8cfbacd3c_8.task = .yes ∧ routeCheck check_a2f8cfbacd3c_8.route e = .yes :=
  completed_iff check_a2f8cfbacd3c_8 e
example : tests check_a2f8cfbacd3c_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第十五条（节选）　居民委员会根据规模大小和居民的居住状况，分设若干居民小组。
指定主体实际经办的核对
-/
def check_a2f8cfbacd3c_15 : Rule :=
  ⟨"居民委员会", "居民委员会", "根据规模大小和居民的居住状况，分设若干居民小组", .routine⟩
theorem rule_a2f8cfbacd3c_15 (e : Evidence) :
    completed check_a2f8cfbacd3c_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_a2f8cfbacd3c_15.scope = .yes ∧
    e.identity check_a2f8cfbacd3c_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a2f8cfbacd3c_15.office check_a2f8cfbacd3c_15.task = .yes ∧
    e.recorded check_a2f8cfbacd3c_15.office check_a2f8cfbacd3c_15.task = .yes ∧ routeCheck check_a2f8cfbacd3c_15.route e = .yes :=
  completed_iff check_a2f8cfbacd3c_15 e
example : tests check_a2f8cfbacd3c_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第二十八条（节选）　公共就业服务机构根据同级人民政府确定的就业工作目标任务，制定就业服务计划，推动落实就业扶持政策，组织实施就业服务项目，开展人力资源市场调查分析，为劳动者和用人单位提供就业服务，并受县级以上人民政府人力资源和社会保障行政部门委托经办促进就业的相关事务。
指定主体实际经办的核对
-/
def check_72cbf271705b_28 : Rule :=
  ⟨"公共就业服务机构", "公共就业服务机构", "根据同级人民政府确定的就业工作目标任务，制定就业服务计划，推动落实就业扶持政策，组织实施就业服务项目，开展人力资源市场调查分析，为劳动者和用人单位提供就业服务，并受县级以上人民政府人力资源和社会保障行政部门委托经办促进就业的相关事务", .routine⟩
theorem rule_72cbf271705b_28 (e : Evidence) :
    completed check_72cbf271705b_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_72cbf271705b_28.scope = .yes ∧
    e.identity check_72cbf271705b_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_72cbf271705b_28.office check_72cbf271705b_28.task = .yes ∧
    e.recorded check_72cbf271705b_28.office check_72cbf271705b_28.task = .yes ∧ routeCheck check_72cbf271705b_28.route e = .yes :=
  completed_iff check_72cbf271705b_28 e
example : tests check_72cbf271705b_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
原文节选
第七条（节选）　自然人、法人及其他组织向红十字会捐赠款物的,依法享受税收优惠。
指定主体实际经办的核对
-/
def check_a338067dce67_7 : Rule :=
  ⟨"自然人、法人及其他组织", "自然人、法人及其他组织", "向红十字会捐赠款物的,依法享受税收优惠", .routine⟩
theorem rule_a338067dce67_7 (e : Evidence) :
    completed check_a338067dce67_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_a338067dce67_7.scope = .yes ∧
    e.identity check_a338067dce67_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a338067dce67_7.office check_a338067dce67_7.task = .yes ∧
    e.recorded check_a338067dce67_7.office check_a338067dce67_7.task = .yes ∧ routeCheck check_a338067dce67_7.route e = .yes :=
  completed_iff check_a338067dce67_7 e
example : tests check_a338067dce67_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第三十一条（节选）　工会实施劳动法律监督活动所需经费从本级工会经费列支。
指定主体实际经办的核对
-/
def check_2d720dfe8d41_31 : Rule :=
  ⟨"工会", "工会", "实施劳动法律监督活动所需经费从本级工会经费列支", .routine⟩
theorem rule_2d720dfe8d41_31 (e : Evidence) :
    completed check_2d720dfe8d41_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_2d720dfe8d41_31.scope = .yes ∧
    e.identity check_2d720dfe8d41_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2d720dfe8d41_31.office check_2d720dfe8d41_31.task = .yes ∧
    e.recorded check_2d720dfe8d41_31.office check_2d720dfe8d41_31.task = .yes ∧ routeCheck check_2d720dfe8d41_31.route e = .yes :=
  completed_iff check_2d720dfe8d41_31 e
example : tests check_2d720dfe8d41_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第三十五条（节选）　各级工会依法对接受劳务派遣的用工单位遵守劳动法律法规、保障劳务派遣人员合法权益的情况进行有组织的群众监督，参照本条例。
指定主体实际经办的核对
-/
def check_2d720dfe8d41_35 : Rule :=
  ⟨"各级工会", "各级工会", "依法对接受劳务派遣的用工单位遵守劳动法律法规、保障劳务派遣人员合法权益的情况进行有组织的群众监督，参照本条例", .routine⟩
theorem rule_2d720dfe8d41_35 (e : Evidence) :
    completed check_2d720dfe8d41_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_2d720dfe8d41_35.scope = .yes ∧
    e.identity check_2d720dfe8d41_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2d720dfe8d41_35.office check_2d720dfe8d41_35.task = .yes ∧
    e.recorded check_2d720dfe8d41_35.office check_2d720dfe8d41_35.task = .yes ∧ routeCheck check_2d720dfe8d41_35.route e = .yes :=
  completed_iff check_2d720dfe8d41_35 e
example : tests check_2d720dfe8d41_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第四十五条（节选）　退回人员返回原征集地后，由原征集地人民政府按照有关规定纳入社会保障体系，享受相应待遇。
指定主体实际经办的核对
-/
def check_e6db9c955604_45 : Rule :=
  ⟨"退回人员返回原征集地后，由", "原征集地人民政府", "按照有关规定纳入社会保障体系，享受相应待遇", .routine⟩
theorem rule_e6db9c955604_45 (e : Evidence) :
    completed check_e6db9c955604_45 e = true ↔ e.sameMatter = true ∧ e.conditions check_e6db9c955604_45.scope = .yes ∧
    e.identity check_e6db9c955604_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e6db9c955604_45.office check_e6db9c955604_45.task = .yes ∧
    e.recorded check_e6db9c955604_45.office check_e6db9c955604_45.task = .yes ∧ routeCheck check_e6db9c955604_45.route e = .yes :=
  completed_iff check_e6db9c955604_45 e
example : tests check_e6db9c955604_45 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第六条（节选）　司法行政部门依法对律师执业进行监督、指导，支持律师协会依法、依协会章程和行业规范对律师执业活动实行行业自律、维护律师执业权利。
指定主体实际经办的核对
-/
def check_bc4e25ffa328_6 : Rule :=
  ⟨"司法行政部门", "司法行政部门", "依法对律师执业进行监督、指导，支持律师协会依法、依协会章程和行业规范对律师执业活动实行行业自律、维护律师执业权利", .routine⟩
theorem rule_bc4e25ffa328_6 (e : Evidence) :
    completed check_bc4e25ffa328_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc4e25ffa328_6.scope = .yes ∧
    e.identity check_bc4e25ffa328_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc4e25ffa328_6.office check_bc4e25ffa328_6.task = .yes ∧
    e.recorded check_bc4e25ffa328_6.office check_bc4e25ffa328_6.task = .yes ∧ routeCheck check_bc4e25ffa328_6.route e = .yes :=
  completed_iff check_bc4e25ffa328_6 e
example : tests check_bc4e25ffa328_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第四十条（节选）　水行政主管部门、生态环境部门按照职责建设永定河流域水生态监测设施，并进行日常监测。
指定主体实际经办的核对
-/
def check_6f3c9167d9fc_40 : Rule :=
  ⟨"水行政主管部门、生态环境部门", "水行政主管部门、生态环境部门", "按照职责建设永定河流域水生态监测设施，并进行日常监测", .routine⟩
theorem rule_6f3c9167d9fc_40 (e : Evidence) :
    completed check_6f3c9167d9fc_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_6f3c9167d9fc_40.scope = .yes ∧
    e.identity check_6f3c9167d9fc_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6f3c9167d9fc_40.office check_6f3c9167d9fc_40.task = .yes ∧
    e.recorded check_6f3c9167d9fc_40.office check_6f3c9167d9fc_40.task = .yes ∧ routeCheck check_6f3c9167d9fc_40.route e = .yes :=
  completed_iff check_6f3c9167d9fc_40 e
example : tests check_6f3c9167d9fc_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第五十条（节选）　消费者权益保护委员会开展消费者组织跨区域联动协作，建立京津冀消费维权协作机制，联合进行商品和服务消费调查，共同发布调查结果，实现消费信息共享。
指定主体实际经办的核对
-/
def check_e832468b6ebf_50 : Rule :=
  ⟨"消费者权益保护委员会", "消费者权益保护委员会", "开展消费者组织跨区域联动协作，建立京津冀消费维权协作机制，联合进行商品和服务消费调查，共同发布调查结果，实现消费信息共享", .routine⟩
theorem rule_e832468b6ebf_50 (e : Evidence) :
    completed check_e832468b6ebf_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_e832468b6ebf_50.scope = .yes ∧
    e.identity check_e832468b6ebf_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e832468b6ebf_50.office check_e832468b6ebf_50.task = .yes ∧
    e.recorded check_e832468b6ebf_50.office check_e832468b6ebf_50.task = .yes ∧ routeCheck check_e832468b6ebf_50.route e = .yes :=
  completed_iff check_e832468b6ebf_50 e
example : tests check_e832468b6ebf_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第十条（节选）　海洋捕捞渔业船舶的船网工具控制指标由省人民政府渔业行政主管部门在国家下达的海洋捕捞渔业船舶船网工具控制指标内核定。
指定主体实际经办的核对
-/
def check_aadfa7586b43_10 : Rule :=
  ⟨"海洋捕捞渔业船舶的船网工具控制指标由", "省人民政府渔业行政主管部门", "在国家下达的海洋捕捞渔业船舶船网工具控制指标内核定", .routine⟩
theorem rule_aadfa7586b43_10 (e : Evidence) :
    completed check_aadfa7586b43_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_aadfa7586b43_10.scope = .yes ∧
    e.identity check_aadfa7586b43_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aadfa7586b43_10.office check_aadfa7586b43_10.task = .yes ∧
    e.recorded check_aadfa7586b43_10.office check_aadfa7586b43_10.task = .yes ∧ routeCheck check_aadfa7586b43_10.route e = .yes :=
  completed_iff check_aadfa7586b43_10 e
example : tests check_aadfa7586b43_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第十条（节选）　省人民政府社会信用信息工作主管部门按照国家有关规定和标准，制定本省社会信用信息标准规范。
指定主体实际经办的核对
-/
def check_c80fa973b298_10 : Rule :=
  ⟨"省人民政府社会信用信息工作主管部门", "省人民政府社会信用信息工作主管部门", "按照国家有关规定和标准，制定本省社会信用信息标准规范", .routine⟩
theorem rule_c80fa973b298_10 (e : Evidence) :
    completed check_c80fa973b298_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_c80fa973b298_10.scope = .yes ∧
    e.identity check_c80fa973b298_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c80fa973b298_10.office check_c80fa973b298_10.task = .yes ∧
    e.recorded check_c80fa973b298_10.office check_c80fa973b298_10.task = .yes ∧ routeCheck check_c80fa973b298_10.route e = .yes :=
  completed_iff check_c80fa973b298_10 e
example : tests check_c80fa973b298_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第三十四条（节选）　省司法、行政执法机关根据本条例可制定实施细则或者办法。
指定主体实际经办的核对
-/
def check_cf68aa3299a4_34 : Rule :=
  ⟨"省司法、行政执法机关", "省司法、行政执法机关", "根据本条例可制定实施细则或者办法", .routine⟩
theorem rule_cf68aa3299a4_34 (e : Evidence) :
    completed check_cf68aa3299a4_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_cf68aa3299a4_34.scope = .yes ∧
    e.identity check_cf68aa3299a4_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cf68aa3299a4_34.office check_cf68aa3299a4_34.task = .yes ∧
    e.recorded check_cf68aa3299a4_34.office check_cf68aa3299a4_34.task = .yes ∧ routeCheck check_cf68aa3299a4_34.route e = .yes :=
  completed_iff check_cf68aa3299a4_34 e
example : tests check_cf68aa3299a4_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
