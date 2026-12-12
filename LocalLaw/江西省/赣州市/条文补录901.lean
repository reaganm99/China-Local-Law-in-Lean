import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第六十一条（节选）　市人民代表大会可以组织关于特定问题的调查委员会。
主体许可行为
-/
def check_f0f6c9e5c15a_61 : Rule := ⟨.may, none, some "市人民代表大会", "组织关于特定问题的调查委员会"⟩
theorem rule_f0f6c9e5c15a_61 (x : Request) :
    basis check_f0f6c9e5c15a_61 x = .allowed ↔ established check_f0f6c9e5c15a_61 x :=
  basis_iff check_f0f6c9e5c15a_61 x
example : tests check_f0f6c9e5c15a_61 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第六十二条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_f0f6c9e5c15a_62 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_f0f6c9e5c15a_62 (x : Request) :
    basis check_f0f6c9e5c15a_62 x = .allowed ↔ established check_f0f6c9e5c15a_62 x :=
  basis_iff check_f0f6c9e5c15a_62 x
example : tests check_f0f6c9e5c15a_62 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第二十二条（节选）　无法立即修复、更换的，可以适当延长期限。
条件许可行为
-/
def check_cbe634df6daf_22 : Rule := ⟨.may, some "无法立即修复、更换的", none, "适当延长期限"⟩
theorem rule_cbe634df6daf_22 (x : Request) :
    basis check_cbe634df6daf_22 x = .allowed ↔ established check_cbe634df6daf_22 x :=
  basis_iff check_cbe634df6daf_22 x
example : tests check_cbe634df6daf_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第五十九条（节选）　不停止建设或者逾期不拆除的，县级以上人民政府可以责令有关部门采取查封施工现场、强制拆除等措施。
条件许可行为
-/
def check_cbe634df6daf_59 : Rule := ⟨.may, some "不停止建设或者逾期不拆除的", some "县级以上人民政府", "责令有关部门采取查封施工现场、强制拆除等措施"⟩
theorem rule_cbe634df6daf_59 (x : Request) :
    basis check_cbe634df6daf_59 x = .allowed ↔ established check_cbe634df6daf_59 x :=
  basis_iff check_cbe634df6daf_59 x
example : tests check_cbe634df6daf_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第二十八条（节选）　市、县级人民政府水行政主管部门可以委托相关专业机构对水土保持监督检查工作提供技术服务。
主体许可行为
-/
def check_184970c0b804_28 : Rule := ⟨.may, none, some "市、县级人民政府水行政主管部门", "委托相关专业机构对水土保持监督检查工作提供技术服务"⟩
theorem rule_184970c0b804_28 (x : Request) :
    basis check_184970c0b804_28 x = .allowed ↔ established check_184970c0b804_28 x :=
  basis_iff check_184970c0b804_28 x
example : tests check_184970c0b804_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《赣州市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f
原文节选
第十三条（节选）　其配偶、父母、子女、兄弟姐妹、祖父母、曾祖父母、孙子女、外祖父母、外曾祖父母、外孙子女、配偶父母、子女配偶临床用血时，可以合计免费使用一千毫升血液。
条件许可行为
-/
def check_393ad164f86e_13 : Rule := ⟨.may, some "其配偶、父母、子女、兄弟姐妹、祖父母、曾祖父母、孙子女、外祖父母、外曾祖父母、外孙子女、配偶父母、子女配偶临床用血时", none, "合计免费使用一千毫升血液"⟩
theorem rule_393ad164f86e_13 (x : Request) :
    basis check_393ad164f86e_13 x = .allowed ↔ established check_393ad164f86e_13 x :=
  basis_iff check_393ad164f86e_13 x
example : tests check_393ad164f86e_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第二十一条（节选）　当事人可以依法自主选择和解、调解、仲裁、行政复议、行政裁决、诉讼以及法律、法规规定的其他途径化解矛盾纠纷。
主体许可行为
-/
def check_12aaa2da370d_21 : Rule := ⟨.may, none, some "当事人", "依法自主选择和解、调解、仲裁、行政复议、行政裁决、诉讼以及法律、法规规定的其他途径化解矛盾纠纷"⟩
theorem rule_12aaa2da370d_21 (x : Request) :
    basis check_12aaa2da370d_21 x = .allowed ↔ established check_12aaa2da370d_21 x :=
  basis_iff check_12aaa2da370d_21 x
example : tests check_12aaa2da370d_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第二十四条（节选）　乡镇（街道）人民调解委员会可以根据需要采取购买服务等方式开展矛盾纠纷多元化解工作。
主体许可行为
-/
def check_12aaa2da370d_24 : Rule := ⟨.may, none, some "乡镇（街道）人民调解委员会", "根据需要采取购买服务等方式开展矛盾纠纷多元化解工作"⟩
theorem rule_12aaa2da370d_24 (x : Request) :
    basis check_12aaa2da370d_24 x = .allowed ↔ established check_12aaa2da370d_24 x :=
  basis_iff check_12aaa2da370d_24 x
example : tests check_12aaa2da370d_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第三十八条（节选）　当事人就部分争议事项达成调解协议的，调解组织可以就该部分依法制作调解协议或者调解书。
条件许可行为
-/
def check_12aaa2da370d_38 : Rule := ⟨.may, some "当事人就部分争议事项达成调解协议的", some "调解组织", "就该部分依法制作调解协议或者调解书"⟩
theorem rule_12aaa2da370d_38 (x : Request) :
    basis check_12aaa2da370d_38 x = .allowed ↔ established check_12aaa2da370d_38 x :=
  basis_iff check_12aaa2da370d_38 x
example : tests check_12aaa2da370d_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第九条（节选）　本市的国家机关、政党、社会团体、企事业单位、其他社会组织和公民可以向市人民代表大会及其常务委员会提出立法建议项目。
主体许可行为
-/
def check_b2672f70f034_9 : Rule := ⟨.may, none, some "本市的国家机关、政党、社会团体、企事业单位、其他社会组织和公民", "向市人民代表大会及其常务委员会提出立法建议项目"⟩
theorem rule_b2672f70f034_9 (x : Request) :
    basis check_b2672f70f034_9 x = .allowed ↔ established check_b2672f70f034_9 x :=
  basis_iff check_b2672f70f034_9 x
example : tests check_b2672f70f034_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第六十条（节选）　市人民代表大会专门委员会、常务委员会工作机构可以组织对有关法规或者法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_b2672f70f034_60 : Rule := ⟨.may, none, some "市人民代表大会专门委员会、常务委员会工作机构", "组织对有关法规或者法规中的有关规定进行立法后评估"⟩
theorem rule_b2672f70f034_60 (x : Request) :
    basis check_b2672f70f034_60 x = .allowed ↔ established check_b2672f70f034_60 x :=
  basis_iff check_b2672f70f034_60 x
example : tests check_b2672f70f034_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
