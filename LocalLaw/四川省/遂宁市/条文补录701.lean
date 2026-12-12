import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第二十四条（节选）　任何单位和个人不得在农贸市场擅自设立活禽屠宰点，非法屠宰活禽。
普遍禁止
-/
def check_e89975e9bbcb_24 : Rule := ⟨.publicActors, "任何单位和个人", "在农贸市场擅自设立活禽屠宰点，非法屠宰活禽", true⟩
theorem rule_e89975e9bbcb_24 (xs : List Entry) :
    review check_e89975e9bbcb_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e89975e9bbcb_24 x :=
  witness _ _
example : tests check_e89975e9bbcb_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助做好本辖区内的机动车公共停车场管理工作，指导居民委员会、村民委员会、物业服务人、业主委员会开展相关工作。
乡镇和街道职责
-/
def check_fe72df39421f_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好本辖区内的机动车公共停车场管理工作，指导居民委员会、村民委员会、物业服务人、业主委员会开展相关工作", false⟩
theorem rule_fe72df39421f_5 (xs : List Entry) :
    review check_fe72df39421f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe72df39421f_5 x :=
  witness _ _
example : tests check_fe72df39421f_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第二十九条（节选）　乡（镇）人民政府、街道办事处应当按照方便群众、合理布局的原则，征求社会公众意见，在农（集）贸市场（摊点）区域外合适地段确定流动摊贩经营区域和时段，并向社会公布。
乡镇和街道职责
-/
def check_7a4e2b8569ae_29 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照方便群众、合理布局的原则，征求社会公众意见，在农（集）贸市场（摊点）区域外合适地段确定流动摊贩经营区域和时段，并向社会公布", false⟩
theorem rule_7a4e2b8569ae_29 (xs : List Entry) :
    review check_7a4e2b8569ae_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7a4e2b8569ae_29 x :=
  witness _ _
example : tests check_7a4e2b8569ae_29 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第五十三条（节选）　任何单位和个人不得擅自将停车场改作他用。
普遍禁止
-/
def check_7a4e2b8569ae_53 : Rule := ⟨.publicActors, "任何单位和个人", "擅自将停车场改作他用", true⟩
theorem rule_7a4e2b8569ae_53 (xs : List Entry) :
    review check_7a4e2b8569ae_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7a4e2b8569ae_53 x :=
  witness _ _
example : tests check_7a4e2b8569ae_53 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第五条（节选）　村（居）民委员会应当加强文明行为宣传和引导，协助做好文明行为促进工作。
村居委员会职责
-/
def check_5414b83900be_5 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为宣传和引导，协助做好文明行为促进工作", false⟩
theorem rule_5414b83900be_5 (xs : List Entry) :
    review check_5414b83900be_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5414b83900be_5 x :=
  witness _ _
example : tests check_5414b83900be_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第十八条（节选）　任何单位和个人不得挪用、侵占、擅自使用业主共有资金。
普遍禁止
-/
def check_8fcc0df56b5b_18 : Rule := ⟨.publicActors, "任何单位和个人", "挪用、侵占、擅自使用业主共有资金", true⟩
theorem rule_8fcc0df56b5b_18 (xs : List Entry) :
    review check_8fcc0df56b5b_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8fcc0df56b5b_18 x :=
  witness _ _
example : tests check_8fcc0df56b5b_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
