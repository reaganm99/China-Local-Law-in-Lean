import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第十七条（节选）　国家机关、社会团体、企业事业单位、村民委员会、居民委员会有权对其工作场所、营业场所或者服务区域范围内发生的不文明行为进行劝阻；
主体权利行使
-/
def check_a34fb5399ec2_17 : Rule := ⟨.right, none, some "国家机关、社会团体、企业事业单位、村民委员会、居民委员会", "对其工作场所、营业场所或者服务区域范围内发生的不文明行为进行劝阻"⟩
theorem rule_a34fb5399ec2_17 (x : Request) :
    basis check_a34fb5399ec2_17 x = .entitled ↔ established check_a34fb5399ec2_17 x :=
  basis_iff check_a34fb5399ec2_17 x
example : tests check_a34fb5399ec2_17 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第十九条（节选）　市、县（区）人民政府可以将符合条件的乡村休闲旅游项目纳入科普基地和中小学学农劳动实践基地范围。
主体许可行为
-/
def check_309a301c4f9c_19 : Rule := ⟨.may, none, some "市、县（区）人民政府", "将符合条件的乡村休闲旅游项目纳入科普基地和中小学学农劳动实践基地范围"⟩
theorem rule_309a301c4f9c_19 (x : Request) :
    basis check_309a301c4f9c_19 x = .allowed ↔ established check_309a301c4f9c_19 x :=
  basis_iff check_309a301c4f9c_19 x
example : tests check_309a301c4f9c_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第二十二条（节选）　市、县（区）人民政府可以根据区域合作协议制定区域旅游联票、给予相关城市的居民门票减免等旅游优惠政策。
主体许可行为
-/
def check_309a301c4f9c_22 : Rule := ⟨.may, none, some "市、县（区）人民政府", "根据区域合作协议制定区域旅游联票、给予相关城市的居民门票减免等旅游优惠政策"⟩
theorem rule_309a301c4f9c_22 (x : Request) :
    basis check_309a301c4f9c_22 x = .allowed ↔ established check_309a301c4f9c_22 x :=
  basis_iff check_309a301c4f9c_22 x
example : tests check_309a301c4f9c_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第八条（节选）　物业服务区域内业主人数较多的，可以以楼层、单元为单位推选业主代表参加业主大会会议。
条件许可行为
-/
def check_1eda1e2d04f7_8 : Rule := ⟨.may, some "物业服务区域内业主人数较多的", none, "以楼层、单元为单位推选业主代表参加业主大会会议"⟩
theorem rule_1eda1e2d04f7_8 (x : Request) :
    basis check_1eda1e2d04f7_8 x = .allowed ↔ established check_1eda1e2d04f7_8 x :=
  basis_iff check_1eda1e2d04f7_8 x
example : tests check_1eda1e2d04f7_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第三十四条（节选）　业主对专项维修资金、利用物业共用部位、共用设施设备进行经营的收入和车位场地使用费等收益资金以及业主大会和业主委员会工作经费的收支情况有异议的，可以要求查询有关财务账簿。
条件许可行为
-/
def check_1eda1e2d04f7_34 : Rule := ⟨.may, some "业主对专项维修资金、利用物业共用部位、共用设施设备进行经营的收入和车位场地使用费等收益资金以及业主大会和业主委员会工作经费的收支情况有异议的", none, "要求查询有关财务账簿"⟩
theorem rule_1eda1e2d04f7_34 (x : Request) :
    basis check_1eda1e2d04f7_34 x = .allowed ↔ established check_1eda1e2d04f7_34 x :=
  basis_iff check_1eda1e2d04f7_34 x
example : tests check_1eda1e2d04f7_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
