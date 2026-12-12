import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第六条（节选）　老旧小区改造后，可以选择聘请物业服务人服务、业主自主管理或者社区党组织与村（居）民委员会协同管理的模式。
条件许可行为
-/
def check_6e1c84881818_6 : Rule := ⟨.may, some "老旧小区改造后", none, "选择聘请物业服务人服务、业主自主管理或者社区党组织与村（居）民委员会协同管理的模式"⟩
theorem rule_6e1c84881818_6 (x : Request) :
    basis check_6e1c84881818_6 x = .allowed ↔ established check_6e1c84881818_6 x :=
  basis_iff check_6e1c84881818_6 x
example : tests check_6e1c84881818_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文节选
第五条（节选）　居民委员会、村民委员会、居民住宅小区业主委员会可以召集居民会议、村民会议、业主大会就本区域内有关养犬管理事项制定居民公约、村规民约、管理规约并监督执行。
主体许可行为
-/
def check_433b3eab09f7_5 : Rule := ⟨.may, none, some "居民委员会、村民委员会、居民住宅小区业主委员会", "召集居民会议、村民会议、业主大会就本区域内有关养犬管理事项制定居民公约、村规民约、管理规约并监督执行"⟩
theorem rule_433b3eab09f7_5 (x : Request) :
    basis check_433b3eab09f7_5 x = .allowed ↔ established check_433b3eab09f7_5 x :=
  basis_iff check_433b3eab09f7_5 x
example : tests check_433b3eab09f7_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第七十九条（节选）　市人民代表大会专门委员会、常务委员会工作委员会在审查中认为市人民政府规章的内容同宪法、法律、行政法规、省地方性法规和市地方性法规相抵触或者存在合法性问题的，可以向制定机关提出书面审查意见；
条件许可行为
-/
def check_38e1a8e9af7a_79 : Rule := ⟨.may, some "市人民代表大会专门委员会、常务委员会工作委员会在审查中认为市人民政府规章的内容同宪法、法律、行政法规、省地方性法规和市地方性法规相抵触或者存在合法性问题的", none, "向制定机关提出书面审查意见"⟩
theorem rule_38e1a8e9af7a_79 (x : Request) :
    basis check_38e1a8e9af7a_79 x = .allowed ↔ established check_38e1a8e9af7a_79 x :=
  basis_iff check_38e1a8e9af7a_79 x
example : tests check_38e1a8e9af7a_79 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第十八条（节选）　住宅小区周边道路具备节假日、夜间等时段性停车条件的，可以设置限时段道路停车泊位。
条件许可行为
-/
def check_81c89f070323_18 : Rule := ⟨.may, some "住宅小区周边道路具备节假日、夜间等时段性停车条件的", none, "设置限时段道路停车泊位"⟩
theorem rule_81c89f070323_18 (x : Request) :
    basis check_81c89f070323_18 x = .allowed ↔ established check_81c89f070323_18 x :=
  basis_iff check_81c89f070323_18 x
example : tests check_81c89f070323_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第三十九条（节选）　没有违法所得的，可以处以罚款；
条件许可行为
-/
def check_81c89f070323_39 : Rule := ⟨.may, some "没有违法所得的", none, "处以罚款"⟩
theorem rule_81c89f070323_39 (x : Request) :
    basis check_81c89f070323_39 x = .allowed ↔ established check_81c89f070323_39 x :=
  basis_iff check_81c89f070323_39 x
example : tests check_81c89f070323_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第九条（节选）　任何单位和个人有权对污染和损害汉江流域水质的行为进行举报。
主体权利行使
-/
def check_119ab8d99c60_9 : Rule := ⟨.right, none, some "任何单位和个人", "对污染和损害汉江流域水质的行为进行举报"⟩
theorem rule_119ab8d99c60_9 (x : Request) :
    basis check_119ab8d99c60_9 x = .entitled ↔ established check_119ab8d99c60_9 x :=
  basis_iff check_119ab8d99c60_9 x
example : tests check_119ab8d99c60_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文节选
第十条（节选）　县级以上公安机关交通管理部门可以委托电动自行车销售者带牌证销售。
主体许可行为
-/
def check_9a52990f049d_10 : Rule := ⟨.may, none, some "县级以上公安机关交通管理部门", "委托电动自行车销售者带牌证销售"⟩
theorem rule_9a52990f049d_10 (x : Request) :
    basis check_9a52990f049d_10 x = .allowed ↔ established check_9a52990f049d_10 x :=
  basis_iff check_9a52990f049d_10 x
example : tests check_9a52990f049d_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第二十一条（节选）　市、县（区）人民政府可以根据实际需要设立陕南民歌保护传承发展研究机构。
主体许可行为
-/
def check_9d6f774e93e3_21 : Rule := ⟨.may, none, some "市、县（区）人民政府", "根据实际需要设立陕南民歌保护传承发展研究机构"⟩
theorem rule_9d6f774e93e3_21 (x : Request) :
    basis check_9d6f774e93e3_21 x = .allowed ↔ established check_9d6f774e93e3_21 x :=
  basis_iff check_9d6f774e93e3_21 x
example : tests check_9d6f774e93e3_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
