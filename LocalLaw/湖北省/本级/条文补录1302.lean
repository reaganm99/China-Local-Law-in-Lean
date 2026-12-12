import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第二十一条（节选）　禁止在英雄烈士纪念设施保护范围内进行其他工程建设。
直接禁止行为
-/
def check_ebb28f10c8a3_21 : Rule := ⟨.direct, "", "", "在英雄烈士纪念设施保护范围内进行其他工程建设"⟩
theorem rule_ebb28f10c8a3_21 (e : Evidence) :
    review check_ebb28f10c8a3_21 e = .conflict ↔ conflictFacts check_ebb28f10c8a3_21 e :=
  conflict_iff check_ebb28f10c8a3_21 e
example : tests check_ebb28f10c8a3_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第十七条（节选）　药品生产、经营企业不得为他人以本企业的名义经营药品提供场所、设施设备、资质证明文件或者票据等便利条件。
直接禁止行为
-/
def check_85d358200c7f_17 : Rule := ⟨.direct, "药品生产、经营企业", "", "为他人以本企业的名义经营药品提供场所、设施设备、资质证明文件或者票据等便利条件"⟩
theorem rule_85d358200c7f_17 (e : Evidence) :
    review check_85d358200c7f_17 e = .conflict ↔ conflictFacts check_85d358200c7f_17 e :=
  conflict_iff check_85d358200c7f_17 e
example : tests check_85d358200c7f_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第十八条（节选）　药品生产企业不得利用药品中转库现货销售药品。
直接禁止行为
-/
def check_85d358200c7f_18 : Rule := ⟨.direct, "药品生产企业", "", "利用药品中转库现货销售药品"⟩
theorem rule_85d358200c7f_18 (e : Evidence) :
    review check_85d358200c7f_18 e = .conflict ↔ conflictFacts check_85d358200c7f_18 e :=
  conflict_iff check_85d358200c7f_18 e
example : tests check_85d358200c7f_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第二十八条（节选）　不得含有表示功效、安全性的断言或者保证；
直接禁止行为
-/
def check_85d358200c7f_28 : Rule := ⟨.direct, "", "", "含有表示功效、安全性的断言或者保证"⟩
theorem rule_85d358200c7f_28 (e : Evidence) :
    review check_85d358200c7f_28 e = .conflict ↔ conflictFacts check_85d358200c7f_28 e :=
  conflict_iff check_85d358200c7f_28 e
example : tests check_85d358200c7f_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第三十九条（节选）　非药品的包装、标签、说明书，不得有涉及药品适应症或者功能主治的治疗疾病的内容。
直接禁止行为
-/
def check_85d358200c7f_39 : Rule := ⟨.direct, "非药品的包装、标签、说明书，", "", "有涉及药品适应症或者功能主治的治疗疾病的内容"⟩
theorem rule_85d358200c7f_39 (e : Evidence) :
    review check_85d358200c7f_39 e = .conflict ↔ conflictFacts check_85d358200c7f_39 e :=
  conflict_iff check_85d358200c7f_39 e
example : tests check_85d358200c7f_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第七条（节选）　行政执法机关及其行政执法人员依法行使职权的活动受法律保护，任何单位和个人不得拒绝、阻碍和干预。
直接禁止行为
-/
def check_5c25e84629db_7 : Rule := ⟨.direct, "行政执法机关及其行政执法人员依法行使职权的活动受法律保护，任何单位和个人", "", "拒绝、阻碍和干预"⟩
theorem rule_5c25e84629db_7 (e : Evidence) :
    review check_5c25e84629db_7 e = .conflict ↔ conflictFacts check_5c25e84629db_7 e :=
  conflict_iff check_5c25e84629db_7 e
example : tests check_5c25e84629db_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第十五条（节选）　合同内容不得违反法律法规和损害国家、社会公共利益。
直接禁止行为
-/
def check_6c94a8a8a5c2_15 : Rule := ⟨.direct, "合同内容", "", "违反法律法规和损害国家、社会公共利益"⟩
theorem rule_6c94a8a8a5c2_15 (e : Evidence) :
    review check_6c94a8a8a5c2_15 e = .conflict ↔ conflictFacts check_6c94a8a8a5c2_15 e :=
  conflict_iff check_6c94a8a8a5c2_15 e
example : tests check_6c94a8a8a5c2_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第三十二条（节选）　商品车发送经营者不得用被发送的车辆从事道路运输经营活动。
直接禁止行为
-/
def check_6c94a8a8a5c2_32 : Rule := ⟨.direct, "商品车发送经营者", "", "用被发送的车辆从事道路运输经营活动"⟩
theorem rule_6c94a8a8a5c2_32 (e : Evidence) :
    review check_6c94a8a8a5c2_32 e = .conflict ↔ conflictFacts check_6c94a8a8a5c2_32 e :=
  conflict_iff check_6c94a8a8a5c2_32 e
example : tests check_6c94a8a8a5c2_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第十一条（节选）　禁止无资质或者超出资质范围承接防雷装置检测。
直接禁止行为
-/
def check_0be4e1b69f9a_11 : Rule := ⟨.direct, "", "", "无资质或者超出资质范围承接防雷装置检测"⟩
theorem rule_0be4e1b69f9a_11 (e : Evidence) :
    review check_0be4e1b69f9a_11 e = .conflict ↔ conflictFacts check_0be4e1b69f9a_11 e :=
  conflict_iff check_0be4e1b69f9a_11 e
example : tests check_0be4e1b69f9a_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第十九条（节选）　禁止生产、销售不符合国家强制性标准或者国家明令淘汰的防雷产品。
直接禁止行为
-/
def check_0be4e1b69f9a_19 : Rule := ⟨.direct, "", "", "生产、销售不符合国家强制性标准或者国家明令淘汰的防雷产品"⟩
theorem rule_0be4e1b69f9a_19 (e : Evidence) :
    review check_0be4e1b69f9a_19 e = .conflict ↔ conflictFacts check_0be4e1b69f9a_19 e :=
  conflict_iff check_0be4e1b69f9a_19 e
example : tests check_0be4e1b69f9a_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第二十五条（节选）　实施许可和登记不得收取任何费用。
直接禁止行为
-/
def check_73230c315ebb_25 : Rule := ⟨.direct, "实施许可和登记", "", "收取任何费用"⟩
theorem rule_73230c315ebb_25 (e : Evidence) :
    review check_73230c315ebb_25 e = .conflict ↔ conflictFacts check_73230c315ebb_25 e :=
  conflict_iff check_73230c315ebb_25 e
example : tests check_73230c315ebb_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第三十一条（节选）　神农架国家公园内禁止新建、改建、扩建矿产资源开发、水电等项目。
直接禁止行为
-/
def check_c51764d30e3d_31 : Rule := ⟨.direct, "神农架国家公园内", "", "新建、改建、扩建矿产资源开发、水电等项目"⟩
theorem rule_c51764d30e3d_31 (e : Evidence) :
    review check_c51764d30e3d_31 e = .conflict ↔ conflictFacts check_c51764d30e3d_31 e :=
  conflict_iff check_c51764d30e3d_31 e
example : tests check_c51764d30e3d_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第四十二条（节选）　公益性项目一般不纳入特许经营范围，不得以特许经营名义将公益性项目和经营项目整体转让、垄断经营。
直接禁止行为
-/
def check_c51764d30e3d_42 : Rule := ⟨.direct, "公益性项目一般不纳入特许经营范围，", "", "以特许经营名义将公益性项目和经营项目整体转让、垄断经营"⟩
theorem rule_c51764d30e3d_42 (e : Evidence) :
    review check_c51764d30e3d_42 e = .conflict ↔ conflictFacts check_c51764d30e3d_42 e :=
  conflict_iff check_c51764d30e3d_42 e
example : tests check_c51764d30e3d_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
