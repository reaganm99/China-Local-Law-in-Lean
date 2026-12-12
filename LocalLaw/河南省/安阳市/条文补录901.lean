import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第三十条（节选）　城镇老旧小区改造涉及利用闲置用房等存量房屋建设各类公共服务设施的，可以在五年内暂不办理变更用地主体和土地使用性质手续；
条件许可行为
-/
def check_5c2b80da91fe_30 : Rule := ⟨.may, some "城镇老旧小区改造涉及利用闲置用房等存量房屋建设各类公共服务设施的", none, "在五年内暂不办理变更用地主体和土地使用性质手续"⟩
theorem rule_5c2b80da91fe_30 (x : Request) :
    basis check_5c2b80da91fe_30 x = .allowed ↔ established check_5c2b80da91fe_30 x :=
  basis_iff check_5c2b80da91fe_30 x
example : tests check_5c2b80da91fe_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第十六条（节选）　市人民政府可以划定并公布高污染燃料禁燃区。
主体许可行为
-/
def check_69e1f0ff1adc_16 : Rule := ⟨.may, none, some "市人民政府", "划定并公布高污染燃料禁燃区"⟩
theorem rule_69e1f0ff1adc_16 (x : Request) :
    basis check_69e1f0ff1adc_16 x = .allowed ↔ established check_69e1f0ff1adc_16 x :=
  basis_iff check_69e1f0ff1adc_16 x
example : tests check_69e1f0ff1adc_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第八条（节选）　任何单位和个人有权对消防安全违法行为劝阻、投诉和举报。
主体权利行使
-/
def check_ed58b16a7439_8 : Rule := ⟨.right, none, some "任何单位和个人", "对消防安全违法行为劝阻、投诉和举报"⟩
theorem rule_ed58b16a7439_8 (x : Request) :
    basis check_ed58b16a7439_8 x = .entitled ↔ established check_ed58b16a7439_8 x :=
  basis_iff check_ed58b16a7439_8 x
example : tests check_ed58b16a7439_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第十五条（节选）　需要上报审批的，可以实行免费代办或者帮办。
条件许可行为
-/
def check_d835a1b409e5_15 : Rule := ⟨.may, some "需要上报审批的", none, "实行免费代办或者帮办"⟩
theorem rule_d835a1b409e5_15 (x : Request) :
    basis check_d835a1b409e5_15 x = .allowed ↔ established check_d835a1b409e5_15 x :=
  basis_iff check_d835a1b409e5_15 x
example : tests check_d835a1b409e5_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第三十二条（节选）　市住房和城乡建设部门可以对房屋建筑和市政基础设施工程按照有关规定取消施工图审查或者缩小审查范围。
主体许可行为
-/
def check_d835a1b409e5_32 : Rule := ⟨.may, none, some "市住房和城乡建设部门", "对房屋建筑和市政基础设施工程按照有关规定取消施工图审查或者缩小审查范围"⟩
theorem rule_d835a1b409e5_32 (x : Request) :
    basis check_d835a1b409e5_32 x = .allowed ↔ established check_d835a1b409e5_32 x :=
  basis_iff check_d835a1b409e5_32 x
example : tests check_d835a1b409e5_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第五十一条（节选）　政务服务管理部门可以委托第三方机构对本行政区域政务服务工作开展调查评估。
主体许可行为
-/
def check_d835a1b409e5_51 : Rule := ⟨.may, none, some "政务服务管理部门", "委托第三方机构对本行政区域政务服务工作开展调查评估"⟩
theorem rule_d835a1b409e5_51 (x : Request) :
    basis check_d835a1b409e5_51 x = .allowed ↔ established check_d835a1b409e5_51 x :=
  basis_iff check_d835a1b409e5_51 x
example : tests check_d835a1b409e5_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第二十二条（节选）　燃气用户对燃气计量装置准确度有异议的，可以向法定计量检定机构申请检定。
条件许可行为
-/
def check_d80167cab51c_22 : Rule := ⟨.may, some "燃气用户对燃气计量装置准确度有异议的", none, "向法定计量检定机构申请检定"⟩
theorem rule_d80167cab51c_22 (x : Request) :
    basis check_d80167cab51c_22 x = .allowed ↔ established check_d80167cab51c_22 x :=
  basis_iff check_d80167cab51c_22 x
example : tests check_d80167cab51c_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
