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

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第三十七条（节选）　无权处理的，应当向区（县级市）住房城乡建设等有关部门报告。
分句条件义务
-/
def check_820066c043cf_37 : Branch := ⟨.d, "无权处理的", "", "向区（县级市）住房城乡建设等有关部门报告", ""⟩
theorem rule_820066c043cf_37 (e) :
    evaluate check_820066c043cf_37 e = .opposed ↔ Violated check_820066c043cf_37 e :=
  conflict_iff _ _
example : tests check_820066c043cf_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第八条（节选）　确需变更的，应当报原批准机关同意。
分句条件义务
-/
def check_b1f0c753829c_8 : Branch := ⟨.d, "确需变更的", "", "报原批准机关同意", ""⟩
theorem rule_b1f0c753829c_8 (e) :
    evaluate check_b1f0c753829c_8 e = .opposed ↔ Violated check_b1f0c753829c_8 e :=
  conflict_iff _ _
example : tests check_b1f0c753829c_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第十条（节选）　按照改变后的使用功能需要提高停车泊位配建标准的，应当按照改变后对应的建设工程项目停车泊位配建标准，配建停车场或者增设停车泊位。
分句条件义务
-/
def check_b1f0c753829c_10 : Branch := ⟨.d, "按照改变后的使用功能需要提高停车泊位配建标准的", "", "按照改变后对应的建设工程项目停车泊位配建标准，配建停车场或者增设停车泊位", ""⟩
theorem rule_b1f0c753829c_10 (e) :
    evaluate check_b1f0c753829c_10 e = .opposed ↔ Violated check_b1f0c753829c_10 e :=
  conflict_iff _ _
example : tests check_b1f0c753829c_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第十五条（节选）　未经验收或者验收不合格的，不得投入使用。
分句条件禁止
-/
def check_0aad0ee87cbc_15 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "投入使用", ""⟩
theorem rule_0aad0ee87cbc_15 (e) :
    evaluate check_0aad0ee87cbc_15 e = .opposed ↔ Violated check_0aad0ee87cbc_15 e :=
  conflict_iff _ _
example : tests check_0aad0ee87cbc_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第十七条（节选）　城乡建设工程需要配套建设供水设施的，应当按照有关标准规范建设，满足供水安全要求。
分句条件义务
-/
def check_0aad0ee87cbc_17 : Branch := ⟨.d, "城乡建设工程需要配套建设供水设施的", "", "按照有关标准规范建设，满足供水安全要求", ""⟩
theorem rule_0aad0ee87cbc_17 (e) :
    evaluate check_0aad0ee87cbc_17 e = .opposed ↔ Violated check_0aad0ee87cbc_17 e :=
  conflict_iff _ _
example : tests check_0aad0ee87cbc_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第十四条（节选）　达不到标准的，区（县级市）人民政府应当通过购置、置换、租赁等方式解决。
分句条件义务
-/
def check_f9d788f9021c_14 : Branch := ⟨.d, "达不到标准的", "区（县级市）人民政府", "通过购置、置换、租赁等方式解决", ""⟩
theorem rule_f9d788f9021c_14 (e) :
    evaluate check_f9d788f9021c_14 e = .opposed ↔ Violated check_f9d788f9021c_14 e :=
  conflict_iff _ _
example : tests check_f9d788f9021c_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第四十四条（节选）　养老机构需要暂停、终止服务的，应当于暂停或者终止服务六十日前，向实施备案的民政部门提交老年人安置方案。
分句条件义务
-/
def check_f9d788f9021c_44 : Branch := ⟨.d, "养老机构需要暂停、终止服务的", "", "于暂停或者终止服务六十日前，向实施备案的民政部门提交老年人安置方案", ""⟩
theorem rule_f9d788f9021c_44 (e) :
    evaluate check_f9d788f9021c_44 e = .opposed ↔ Violated check_f9d788f9021c_44 e :=
  conflict_iff _ _
example : tests check_f9d788f9021c_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第二十二条（节选）　公民应当在指定区域选择安全地带从事垂钓、游玩等亲近海洋活动，不得破坏海洋资源和生态环境。
义务与禁止
-/
def check_7605d4e0e6dc_22 : Branch := ⟨.db, "", "公民", "在指定区域选择安全地带从事垂钓、游玩等亲近海洋活动", "破坏海洋资源和生态环境"⟩
theorem rule_7605d4e0e6dc_22 (e) :
    evaluate check_7605d4e0e6dc_22 e = .opposed ↔ Violated check_7605d4e0e6dc_22 e :=
  conflict_iff _ _
example : tests check_7605d4e0e6dc_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第五十五条（节选）　对属于违法行为的，应当告知有关行政管理部门予以处理。
分句条件义务
-/
def check_7605d4e0e6dc_55 : Branch := ⟨.d, "对属于违法行为的", "", "告知有关行政管理部门予以处理", ""⟩
theorem rule_7605d4e0e6dc_55 (e) :
    evaluate check_7605d4e0e6dc_55 e = .opposed ↔ Violated check_7605d4e0e6dc_55 e :=
  conflict_iff _ _
example : tests check_7605d4e0e6dc_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第十五条（节选）　任何单位和个人不得堵塞、破坏、占用森林防火通道，不得破坏、挪用、侵占其他森林防火设施、设备。
两项禁止
-/
def check_58940e2b3e6b_15 : Branch := ⟨.bb, "", "任何单位和个人", "堵塞、破坏、占用森林防火通道", "破坏、挪用、侵占其他森林防火设施、设备"⟩
theorem rule_58940e2b3e6b_15 (e) :
    evaluate check_58940e2b3e6b_15 e = .opposed ↔ Violated check_58940e2b3e6b_15 e :=
  conflict_iff _ _
example : tests check_58940e2b3e6b_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第十九条（节选）　任何单位和个人不得阻碍护林员和有关工作人员依法履行森林防火职责，不得侮辱、威胁或者殴打、故意伤害护林员和有关工作人员。
两项禁止
-/
def check_58940e2b3e6b_19 : Branch := ⟨.bb, "", "任何单位和个人", "阻碍护林员和有关工作人员依法履行森林防火职责", "侮辱、威胁或者殴打、故意伤害护林员和有关工作人员"⟩
theorem rule_58940e2b3e6b_19 (e) :
    evaluate check_58940e2b3e6b_19 e = .opposed ↔ Violated check_58940e2b3e6b_19 e :=
  conflict_iff _ _
example : tests check_58940e2b3e6b_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第十六条（节选）　确需进入上述海域航行的，应当听从海事管理机构的指挥，并遵守限速规定。
条件下的两项义务
-/
def check_8fc48d1f0467_16 : Branch := ⟨.dd, "确需进入上述海域航行的", "", "听从海事管理机构的指挥", "遵守限速规定"⟩
theorem rule_8fc48d1f0467_16 (e) :
    evaluate check_8fc48d1f0467_16 e = .opposed ↔ Violated check_8fc48d1f0467_16 e :=
  conflict_iff _ _
example : tests check_8fc48d1f0467_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第四十二条（节选）　接到海上险情报告后，市、区（县级市）人民政府应当立即启动应急预案，并采取相应的应急处置措施。
条件下的两项义务
-/
def check_8fc48d1f0467_42 : Branch := ⟨.dd, "接到海上险情报告后", "市、区（县级市）人民政府", "立即启动应急预案", "采取相应的应急处置措施"⟩
theorem rule_8fc48d1f0467_42 (e) :
    evaluate check_8fc48d1f0467_42 e = .opposed ↔ Violated check_8fc48d1f0467_42 e :=
  conflict_iff _ _
example : tests check_8fc48d1f0467_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第三十三条（节选）　已经造成破坏的，应当按照谁破坏谁修复的原则，限期进行修复。
分句条件义务
-/
def check_329ec2c4b1d8_33 : Branch := ⟨.d, "已经造成破坏的", "", "按照谁破坏谁修复的原则，限期进行修复", ""⟩
theorem rule_329ec2c4b1d8_33 (e) :
    evaluate check_329ec2c4b1d8_33 e = .opposed ↔ Violated check_329ec2c4b1d8_33 e :=
  conflict_iff _ _
example : tests check_329ec2c4b1d8_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第十二条（节选）　确需修改的，应当按照规划编制程序经原批准机关批准。
分句条件义务
-/
def check_5aebaae81f5b_12 : Branch := ⟨.d, "确需修改的", "", "按照规划编制程序经原批准机关批准", ""⟩
theorem rule_5aebaae81f5b_12 (e) :
    evaluate check_5aebaae81f5b_12 e = .opposed ↔ Violated check_5aebaae81f5b_12 e :=
  conflict_iff _ _
example : tests check_5aebaae81f5b_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第二十四条（节选）　发现水量、水温、水位、水质等出现明显异常时，应当组织有关部门查明异常原因，并采取相应处置措施。
条件下的两项义务
-/
def check_5aebaae81f5b_24 : Branch := ⟨.dd, "发现水量、水温、水位、水质等出现明显异常时", "", "组织有关部门查明异常原因", "采取相应处置措施"⟩
theorem rule_5aebaae81f5b_24 (e) :
    evaluate check_5aebaae81f5b_24 e = .opposed ↔ Violated check_5aebaae81f5b_24 e :=
  conflict_iff _ _
example : tests check_5aebaae81f5b_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第二十五条（节选）　温泉资源开采单位发现水量、水温、水位、水质等出现明显异常时，应当暂停开采活动，并向所在区（县级市）人民政府自然资源主管部门报告。
条件下的两项义务
-/
def check_5aebaae81f5b_25 : Branch := ⟨.dd, "温泉资源开采单位发现水量、水温、水位、水质等出现明显异常时", "", "暂停开采活动", "向所在区（县级市）人民政府自然资源主管部门报告"⟩
theorem rule_5aebaae81f5b_25 (e) :
    evaluate check_5aebaae81f5b_25 e = .opposed ↔ Violated check_5aebaae81f5b_25 e :=
  conflict_iff _ _
example : tests check_5aebaae81f5b_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第四十一条（节选）　其他单位和个人不得在城市道路、街巷和建筑退让红线公共区域设置停车泊位，不得擅自占用、损毁、撤除停车泊位及其附属设施。
两项禁止
-/
def check_a351da003a05_41 : Branch := ⟨.bb, "", "其他单位和个人", "在城市道路、街巷和建筑退让红线公共区域设置停车泊位", "擅自占用、损毁、撤除停车泊位及其附属设施"⟩
theorem rule_a351da003a05_41 (e) :
    evaluate check_a351da003a05_41 e = .opposed ↔ Violated check_a351da003a05_41 e :=
  conflict_iff _ _
example : tests check_a351da003a05_41 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第十七条（节选）　任何单位和个人不得侵占、损毁、擅自移动用水计量设施，不得干扰用水计量。
两项禁止
-/
def check_96c2df1d4fe3_17 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损毁、擅自移动用水计量设施", "干扰用水计量"⟩
theorem rule_96c2df1d4fe3_17 (e) :
    evaluate check_96c2df1d4fe3_17 e = .opposed ↔ Violated check_96c2df1d4fe3_17 e :=
  conflict_iff _ _
example : tests check_96c2df1d4fe3_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
