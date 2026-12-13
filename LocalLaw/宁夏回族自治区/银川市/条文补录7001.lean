import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文节选
第三十条（节选）　在建设、使用监控报警系统及其信息资料时，侵犯公民、法人或者其他组织的合法权益的，有关单位和个人应当依法承担相应的法律责任。
条件与规范方向核对
-/
def check_e87cadd6622b_30 : Rule :=
  ⟨"在建设、使用监控报警系统及其信息资料时，侵犯公民、法人或者其他组织的合法权益", .condition, "有关单位和个人", .duty, "依法承担相应的法律责任"⟩
theorem rule_e87cadd6622b_30 (e : Evidence) :
    (review check_e87cadd6622b_30 e = .missing ∨ review check_e87cadd6622b_30 e = .prohibited) ↔
    conflict check_e87cadd6622b_30 e := conflict_iff check_e87cadd6622b_30 e
example : tests check_e87cadd6622b_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第十五条（节选）　携带外来犬只进入本市的，携犬人应当持有有效的犬只免疫证明；
条件与规范方向核对
-/
def check_16373920787c_15 : Rule :=
  ⟨"携带外来犬只进入本市", .condition, "携犬人", .duty, "持有有效的犬只免疫证明"⟩
theorem rule_16373920787c_15 (e : Evidence) :
    (review check_16373920787c_15 e = .missing ∨ review check_16373920787c_15 e = .prohibited) ↔
    conflict check_16373920787c_15 e := conflict_iff check_16373920787c_15 e
example : tests check_16373920787c_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第十六条（节选）　动物园、专业表演团体、科研机构等单位因工作需要养犬的，应当持有有效的犬只免疫证明，到县（市）区人民政府综合执法部门办理备案登记。
条件与规范方向核对
-/
def check_16373920787c_16 : Rule :=
  ⟨"动物园、专业表演团体、科研机构等单位因工作需要养犬", .condition, "", .duty, "持有有效的犬只免疫证明，到县（市）区人民政府综合执法部门办理备案登记"⟩
theorem rule_16373920787c_16 (e : Evidence) :
    (review check_16373920787c_16 e = .missing ∨ review check_16373920787c_16 e = .prohibited) ↔
    conflict check_16373920787c_16 e := conflict_iff check_16373920787c_16 e
example : tests check_16373920787c_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第二十二条（节选）　违反本条例规定，未采取避让保护措施或不按避让保护措施施工的，古树名木管理部门有权责令停止施工。
条件与规范方向核对
-/
def check_43ae04c9d50b_22 : Rule :=
  ⟨"违反本条例规定，未采取避让保护措施或不按避让保护措施施工", .condition, "古树名木管理部门", .right, "责令停止施工"⟩
theorem rule_43ae04c9d50b_22 (e : Evidence) :
    (review check_43ae04c9d50b_22 e = .missing ∨ review check_43ae04c9d50b_22 e = .prohibited) ↔
    conflict check_43ae04c9d50b_22 e := conflict_iff check_43ae04c9d50b_22 e
example : tests check_43ae04c9d50b_22 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《银川市学生校外就餐休息场所卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512
原文节选
第六条（节选）　开办学生校外就餐休息场所的，应当依法取得营业执照和食品生产经营登记证，方可从事经营活动。
条件与规范方向核对
-/
def check_d3559e3e08d8_6 : Rule :=
  ⟨"开办学生校外就餐休息场所", .condition, "", .duty, "依法取得营业执照和食品生产经营登记证，方可从事经营活动"⟩
theorem rule_d3559e3e08d8_6 (e : Evidence) :
    (review check_d3559e3e08d8_6 e = .missing ∨ review check_d3559e3e08d8_6 e = .prohibited) ↔
    conflict check_d3559e3e08d8_6 e := conflict_iff check_d3559e3e08d8_6 e
example : tests check_d3559e3e08d8_6 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第十七条（节选）　在户外广告设施设置许可期限内变更户外广告设施的规格、结构、色彩、材质等许可事项的，户外广告设置者应当按照本条例规定重新办理设施设置许可。
条件与规范方向核对
-/
def check_eb1a1ed4a351_17 : Rule :=
  ⟨"在户外广告设施设置许可期限内变更户外广告设施的规格、结构、色彩、材质等许可事项", .condition, "户外广告设置者", .duty, "按照本条例规定重新办理设施设置许可"⟩
theorem rule_eb1a1ed4a351_17 (e : Evidence) :
    (review check_eb1a1ed4a351_17 e = .missing ∨ review check_eb1a1ed4a351_17 e = .prohibited) ↔
    conflict check_eb1a1ed4a351_17 e := conflict_iff check_eb1a1ed4a351_17 e
example : tests check_eb1a1ed4a351_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
