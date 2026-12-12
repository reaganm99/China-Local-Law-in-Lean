import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第十二条（节选）　市人民政府、市人民代表大会专门委员会、常务委员会工作机构和办事机构可以提出制定地方性法规的建议。
主体许可行为
-/
def check_a4c7a87c16d3_12 : Rule := ⟨.may, none, some "市人民政府、市人民代表大会专门委员会、常务委员会工作机构和办事机构", "提出制定地方性法规的建议"⟩
theorem rule_a4c7a87c16d3_12 (x : Request) :
    basis check_a4c7a87c16d3_12 x = .allowed ↔ established check_a4c7a87c16d3_12 x :=
  basis_iff check_a4c7a87c16d3_12 x
example : tests check_a4c7a87c16d3_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第三十二条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_a4c7a87c16d3_32 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_a4c7a87c16d3_32 (x : Request) :
    basis check_a4c7a87c16d3_32 x = .allowed ↔ established check_a4c7a87c16d3_32 x :=
  basis_iff check_a4c7a87c16d3_32 x
example : tests check_a4c7a87c16d3_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第三十八条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后再交付表决。
条件许可行为
-/
def check_a4c7a87c16d3_38 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后再交付表决"⟩
theorem rule_a4c7a87c16d3_38 (x : Request) :
    basis check_a4c7a87c16d3_38 x = .allowed ↔ established check_a4c7a87c16d3_38 x :=
  basis_iff check_a4c7a87c16d3_38 x
example : tests check_a4c7a87c16d3_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第七十三条（节选）　地方性法规实施满两年后，市人民代表大会有关专门委员会或者常务委员会有关工作机构、办事机构可以组织对地方性法规或者地方性法规中有关规定进行立法后评估。
条件许可行为
-/
def check_a4c7a87c16d3_73 : Rule := ⟨.may, some "地方性法规实施满两年后", some "市人民代表大会有关专门委员会或者常务委员会有关工作机构、办事机构", "组织对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_a4c7a87c16d3_73 (x : Request) :
    basis check_a4c7a87c16d3_73 x = .allowed ↔ established check_a4c7a87c16d3_73 x :=
  basis_iff check_a4c7a87c16d3_73 x
example : tests check_a4c7a87c16d3_73 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第十九条（节选）　有特殊情形需要延期交纳并与供热单位协商一致的，可以按约定延期交纳。
条件许可行为
-/
def check_61d3247671f5_19 : Rule := ⟨.may, some "有特殊情形需要延期交纳并与供热单位协商一致的", none, "按约定延期交纳"⟩
theorem rule_61d3247671f5_19 (x : Request) :
    basis check_61d3247671f5_19 x = .allowed ↔ established check_61d3247671f5_19 x :=
  basis_iff check_61d3247671f5_19 x
example : tests check_61d3247671f5_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第二十条（节选）　未按要求进行整改的，住房和城乡建设行政主管部门可以关闭该项目网上打印商品房买卖合同功能。
条件许可行为
-/
def check_40da93d32d88_20 : Rule := ⟨.may, some "未按要求进行整改的", some "住房和城乡建设行政主管部门", "关闭该项目网上打印商品房买卖合同功能"⟩
theorem rule_40da93d32d88_20 (x : Request) :
    basis check_40da93d32d88_20 x = .allowed ↔ established check_40da93d32d88_20 x :=
  basis_iff check_40da93d32d88_20 x
example : tests check_40da93d32d88_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第七条（节选）　投资、捐资、认种、认养的单位和个人可以享有绿地、树木养护期间的冠名权。
主体许可行为
-/
def check_b64c880e607e_7 : Rule := ⟨.may, none, some "投资、捐资、认种、认养的单位和个人", "享有绿地、树木养护期间的冠名权"⟩
theorem rule_b64c880e607e_7 (x : Request) :
    basis check_b64c880e607e_7 x = .allowed ↔ established check_b64c880e607e_7 x :=
  basis_iff check_b64c880e607e_7 x
example : tests check_b64c880e607e_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第十四条（节选）　市、县（市）区环境卫生主管部门可以通过招标等方式选择具备条件的单位从事生活垃圾的清扫、收集、运输和处理。
主体许可行为
-/
def check_56f412c2b1ac_14 : Rule := ⟨.may, none, some "市、县（市）区环境卫生主管部门", "通过招标等方式选择具备条件的单位从事生活垃圾的清扫、收集、运输和处理"⟩
theorem rule_56f412c2b1ac_14 (x : Request) :
    basis check_56f412c2b1ac_14 x = .allowed ↔ established check_56f412c2b1ac_14 x :=
  basis_iff check_56f412c2b1ac_14 x
example : tests check_56f412c2b1ac_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
