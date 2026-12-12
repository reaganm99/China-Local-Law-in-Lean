import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第三十条（节选）　市、水库水源保护区域所在的县级人民政府有关主管部门可以将其行使的涉及水库水源保护的行政处罚权委托市人民政府水库水源保护管理机构行使。
主体许可行为
-/
def check_c728bf1fa98c_30 : Rule := ⟨.may, none, some "市、水库水源保护区域所在的县级人民政府有关主管部门", "将其行使的涉及水库水源保护的行政处罚权委托市人民政府水库水源保护管理机构行使"⟩
theorem rule_c728bf1fa98c_30 (x : Request) :
    basis check_c728bf1fa98c_30 x = .allowed ↔ established check_c728bf1fa98c_30 x :=
  basis_iff check_c728bf1fa98c_30 x
example : tests check_c728bf1fa98c_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第九条（节选）　国家机关、政党、社会团体、企业事业组织以及公民可以向市人民代表大会及其常务委员会提出立法建议。
主体许可行为
-/
def check_098a6b3f1848_9 : Rule := ⟨.may, none, some "国家机关、政党、社会团体、企业事业组织以及公民", "向市人民代表大会及其常务委员会提出立法建议"⟩
theorem rule_098a6b3f1848_9 (x : Request) :
    basis check_098a6b3f1848_9 x = .allowed ↔ established check_098a6b3f1848_9 x :=
  basis_iff check_098a6b3f1848_9 x
example : tests check_098a6b3f1848_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第三十二条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议交付表决；
条件许可行为
-/
def check_098a6b3f1848_32 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议交付表决"⟩
theorem rule_098a6b3f1848_32 (x : Request) :
    basis check_098a6b3f1848_32 x = .allowed ↔ established check_098a6b3f1848_32 x :=
  basis_iff check_098a6b3f1848_32 x
example : tests check_098a6b3f1848_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三明市农村消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86
原文节选
第七条（节选）　村（居）民委员会单独建立微型消防站确有困难的，可以按照就近原则联合组建微型消防站。
条件许可行为
-/
def check_5ce5789478fa_7 : Rule := ⟨.may, some "村（居）民委员会单独建立微型消防站确有困难的", none, "按照就近原则联合组建微型消防站"⟩
theorem rule_5ce5789478fa_7 (x : Request) :
    basis check_5ce5789478fa_7 x = .allowed ↔ established check_5ce5789478fa_7 x :=
  basis_iff check_5ce5789478fa_7 x
example : tests check_5ce5789478fa_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第二十七条（节选）　城市管理部门可以向社会购买犬只收容、留检、救助、处置服务。
主体许可行为
-/
def check_09e3fa417a65_27 : Rule := ⟨.may, none, some "城市管理部门", "向社会购买犬只收容、留检、救助、处置服务"⟩
theorem rule_09e3fa417a65_27 (x : Request) :
    basis check_09e3fa417a65_27 x = .allowed ↔ established check_09e3fa417a65_27 x :=
  basis_iff check_09e3fa417a65_27 x
example : tests check_09e3fa417a65_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
