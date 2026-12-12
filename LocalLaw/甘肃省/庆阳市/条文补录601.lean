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

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第四十八条（节选）　市人民代表大会及其常务委员会制定的地方性法规和法规修改、废止决定报经批准后，市人民代表大会常务委员会应当及时发布公告予以公布，并在常务委员会公报、庆阳人大网及《陇东报》全文刊登文本以及草案的说明、审议结果报告等。
条件下的两项义务
-/
def check_ccda66aa0b63_48 : Branch := ⟨.dd, "市人民代表大会及其常务委员会制定的地方性法规和法规修改、废止决定报经批准后", "市人民代表大会常务委员会", "及时发布公告予以公布", "在常务委员会公报、庆阳人大网及《陇东报》全文刊登文本以及草案的说明、审议结果报告等"⟩
theorem rule_ccda66aa0b63_48 (e) :
    evaluate check_ccda66aa0b63_48 e = .opposed ↔ Violated check_ccda66aa0b63_48 e :=
  conflict_iff _ _
example : tests check_ccda66aa0b63_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第十二条（节选）　已配建停车场（库）达不到改变功能后的配建停车位标准的，应当按改变功能后的标准配建停车场（库）或者增加停车位。
分句条件义务
-/
def check_75c11ec3df8f_12 : Branch := ⟨.d, "已配建停车场（库）达不到改变功能后的配建停车位标准的", "", "按改变功能后的标准配建停车场（库）或者增加停车位", ""⟩
theorem rule_75c11ec3df8f_12 (e) :
    evaluate check_75c11ec3df8f_12 e = .opposed ↔ Violated check_75c11ec3df8f_12 e :=
  conflict_iff _ _
example : tests check_75c11ec3df8f_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第十七条（节选）　在规划和建设停车设施时，应当将电动汽车等新能源汽车充电设施纳入规划设计方案，并具备新能源汽车充电设施安装条件。
条件下的两项义务
-/
def check_75c11ec3df8f_17 : Branch := ⟨.dd, "在规划和建设停车设施时", "", "将电动汽车等新能源汽车充电设施纳入规划设计方案", "具备新能源汽车充电设施安装条件"⟩
theorem rule_75c11ec3df8f_17 (e) :
    evaluate check_75c11ec3df8f_17 e = .opposed ↔ Violated check_75c11ec3df8f_17 e :=
  conflict_iff _ _
example : tests check_75c11ec3df8f_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第三十四条（节选）　公安机关交通管理部门在设置道路路内停车泊位时，应当按照《城市道路路内停车泊位设置规范》等国家有关标准施划停车位，并设置停车标志。
条件下的两项义务
-/
def check_75c11ec3df8f_34 : Branch := ⟨.dd, "公安机关交通管理部门在设置道路路内停车泊位时", "", "按照《城市道路路内停车泊位设置规范》等国家有关标准施划停车位", "设置停车标志"⟩
theorem rule_75c11ec3df8f_34 (e) :
    evaluate check_75c11ec3df8f_34 e = .opposed ↔ Violated check_75c11ec3df8f_34 e :=
  conflict_iff _ _
example : tests check_75c11ec3df8f_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第十条（节选）　从事燃气经营活动的，应当依法取得燃气经营许可证，并按照许可证规定的经营范围、期限和燃气种类等开展经营活动。
条件下的两项义务
-/
def check_a9765f70e928_10 : Branch := ⟨.dd, "从事燃气经营活动的", "", "依法取得燃气经营许可证", "按照许可证规定的经营范围、期限和燃气种类等开展经营活动"⟩
theorem rule_a9765f70e928_10 (e) :
    evaluate check_a9765f70e928_10 e = .opposed ↔ Violated check_a9765f70e928_10 e :=
  conflict_iff _ _
example : tests check_a9765f70e928_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第十三条（节选）　既有燃气管道未安装泄漏自动切断和报警装置的，应当进行更新安装。
分句条件义务
-/
def check_a9765f70e928_13 : Branch := ⟨.d, "既有燃气管道未安装泄漏自动切断和报警装置的", "", "进行更新安装", ""⟩
theorem rule_a9765f70e928_13 (e) :
    evaluate check_a9765f70e928_13 e = .opposed ↔ Violated check_a9765f70e928_13 e :=
  conflict_iff _ _
example : tests check_a9765f70e928_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第三十五条（节选）　任何单位和个人不得侵占、毁损、擅自拆除或者移动燃气设施，不得毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志。
两项禁止
-/
def check_a9765f70e928_35 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁损、擅自拆除或者移动燃气设施", "毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志"⟩
theorem rule_a9765f70e928_35 (e) :
    evaluate check_a9765f70e928_35 e = .opposed ↔ Violated check_a9765f70e928_35 e :=
  conflict_iff _ _
example : tests check_a9765f70e928_35 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第三十七条（节选）　施工单位在施工过程中发现有未查明的燃气管道设施的，应当立即停止施工，并告知建设单位和管道燃气经营者。
条件下的两项义务
-/
def check_a9765f70e928_37 : Branch := ⟨.dd, "施工单位在施工过程中发现有未查明的燃气管道设施的", "", "立即停止施工", "告知建设单位和管道燃气经营者"⟩
theorem rule_a9765f70e928_37 (e) :
    evaluate check_a9765f70e928_37 e = .opposed ↔ Violated check_a9765f70e928_37 e :=
  conflict_iff _ _
example : tests check_a9765f70e928_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第四十二条（节选）　燃气经营者发现用户的燃气设施存在安全事故隐患的，应当及时书面告知燃气用户整改时限和整改方式，并指导用户及时整改。
条件下的两项义务
-/
def check_a9765f70e928_42 : Branch := ⟨.dd, "燃气经营者发现用户的燃气设施存在安全事故隐患的", "", "及时书面告知燃气用户整改时限和整改方式", "指导用户及时整改"⟩
theorem rule_a9765f70e928_42 (e) :
    evaluate check_a9765f70e928_42 e = .opposed ↔ Violated check_a9765f70e928_42 e :=
  conflict_iff _ _
example : tests check_a9765f70e928_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第四十九条（节选）　燃气安全事故经调查确定为责任事故的，应当查明原因、明确责任，并依法予以追究。
条件下的两项义务
-/
def check_a9765f70e928_49 : Branch := ⟨.dd, "燃气安全事故经调查确定为责任事故的", "", "查明原因、明确责任", "依法予以追究"⟩
theorem rule_a9765f70e928_49 (e) :
    evaluate check_a9765f70e928_49 e = .opposed ↔ Violated check_a9765f70e928_49 e :=
  conflict_iff _ _
example : tests check_a9765f70e928_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第四十二条（节选）　建设单位销售房屋时，应当在销售场所公示经批准的规划设计方案、物业管理区域资料、临时管理规约、前期物业服务合同等材料和物业管理用房、共用部位、共用设施设备等信息，并向房屋买受人提供书面告知材料。
条件下的两项义务
-/
def check_e39cb1f0f207_42 : Branch := ⟨.dd, "建设单位销售房屋时", "", "在销售场所公示经批准的规划设计方案、物业管理区域资料、临时管理规约、前期物业服务合同等材料和物业管理用房、共用部位、共用设施设备等信息", "向房屋买受人提供书面告知材料"⟩
theorem rule_e39cb1f0f207_42 (e) :
    evaluate check_e39cb1f0f207_42 e = .opposed ↔ Violated check_e39cb1f0f207_42 e :=
  conflict_iff _ _
example : tests check_e39cb1f0f207_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第六十二条（节选）　业主、物业使用人应当遵守法律法规、管理规约和业主大会决定，不得损害公共利益和他人合法权益。
义务与禁止
-/
def check_e39cb1f0f207_62 : Branch := ⟨.db, "", "业主、物业使用人", "遵守法律法规、管理规约和业主大会决定", "损害公共利益和他人合法权益"⟩
theorem rule_e39cb1f0f207_62 (e) :
    evaluate check_e39cb1f0f207_62 e = .opposed ↔ Violated check_e39cb1f0f207_62 e :=
  conflict_iff _ _
example : tests check_e39cb1f0f207_62 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第六十九条（节选）　建设单位或者售房单位在办理网签备案时，应当提供住宅专项维修资金专用收据；
分句条件义务
-/
def check_e39cb1f0f207_69 : Branch := ⟨.d, "建设单位或者售房单位在办理网签备案时", "", "提供住宅专项维修资金专用收据", ""⟩
theorem rule_e39cb1f0f207_69 (e) :
    evaluate check_e39cb1f0f207_69 e = .opposed ↔ Violated check_e39cb1f0f207_69 e :=
  conflict_iff _ _
example : tests check_e39cb1f0f207_69 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第九条（节选）　确因国家发展战略和国计民生需要建设的，应当进行科学论证，并依法办理审批手续。
条件下的两项义务
-/
def check_56798317ad8d_9 : Branch := ⟨.dd, "确因国家发展战略和国计民生需要建设的", "", "进行科学论证", "依法办理审批手续"⟩
theorem rule_56798317ad8d_9 (e) :
    evaluate check_56798317ad8d_9 e = .opposed ↔ Violated check_56798317ad8d_9 e :=
  conflict_iff _ _
example : tests check_56798317ad8d_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第二十四条（节选）　未建设连接管网等设施的，不得投入使用。
分句条件禁止
-/
def check_56798317ad8d_24 : Branch := ⟨.b, "未建设连接管网等设施的", "", "投入使用", ""⟩
theorem rule_56798317ad8d_24 (e) :
    evaluate check_56798317ad8d_24 e = .opposed ↔ Violated check_56798317ad8d_24 e :=
  conflict_iff _ _
example : tests check_56798317ad8d_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
