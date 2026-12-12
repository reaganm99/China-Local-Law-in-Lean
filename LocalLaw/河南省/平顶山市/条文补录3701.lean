import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第十四条（节选）　在城市、镇规划区内建设临时建设工程的，建设单位或者个人应当持土地使用证明文件、建设工程设计方案等材料，向城乡规划主管部门申请办理临时建设工程规划许可证。
条件履责分支核对
-/
def check_fc9e81568cf3_14 : Rule := ⟨"在城市、镇规划区内建设临时建设工程的", .caseFact, "建设单位或者个人", .duty, "持土地使用证明文件、建设工程设计方案等材料，向城乡规划主管部门申请办理临时建设工程规划许可证"⟩
theorem rule_fc9e81568cf3_14 (e : Evidence) :
    favorable (review check_fc9e81568cf3_14 e) ↔ supported check_fc9e81568cf3_14 e :=
  review_iff check_fc9e81568cf3_14 e
example : tests check_fc9e81568cf3_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第十五条（节选）　因城市建设需要迁移、拆除、占用、关闭城市公共汽车客运设施的，建设单位应当听取交通运输主管部门意见，并且按照有关规定补建或者采取其他补救措施。
条件履责分支核对
-/
def check_010104d99d63_15 : Rule := ⟨"因城市建设需要迁移、拆除、占用、关闭城市公共汽车客运设施的", .caseFact, "建设单位", .duty, "听取交通运输主管部门意见，并且按照有关规定补建或者采取其他补救措施"⟩
theorem rule_010104d99d63_15 (e : Evidence) :
    favorable (review check_010104d99d63_15 e) ↔ supported check_010104d99d63_15 e :=
  review_iff check_010104d99d63_15 e
example : tests check_010104d99d63_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第二十二条（节选）　特许经营期限届满前，交通运输主管部门应当依法重新确定城市公共汽车客运经营者，在同等条件下优先选择原城市公共汽车客运经营者。
事前履责分支核对
-/
def check_010104d99d63_22 : Rule := ⟨"特许经营期限届满前", .before, "交通运输主管部门", .duty, "依法重新确定城市公共汽车客运经营者，在同等条件下优先选择原城市公共汽车客运经营者"⟩
theorem rule_010104d99d63_22 (e : Evidence) :
    favorable (review check_010104d99d63_22 e) ↔ supported check_010104d99d63_22 e :=
  review_iff check_010104d99d63_22 e
example : tests check_010104d99d63_22 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第十八条（节选）　在其他区域进行露天烧烤经营的，应当使用无烟烧烤炉具或者油烟净化设施，保持城市市容和环境卫生整洁。
条件履责分支核对
-/
def check_f98936faa82b_18 : Rule := ⟨"在其他区域进行露天烧烤经营的", .caseFact, "", .duty, "使用无烟烧烤炉具或者油烟净化设施，保持城市市容和环境卫生整洁"⟩
theorem rule_f98936faa82b_18 (e : Evidence) :
    favorable (review check_f98936faa82b_18 e) ↔ supported check_f98936faa82b_18 e :=
  review_iff check_f98936faa82b_18 e
example : tests check_f98936faa82b_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第十七条（节选）　建设工程项目附属绿化工程设计方案，按照基本建设程序审批时，应当有城市绿化行政主管部门参加审查。
当时履责分支核对
-/
def check_64d87ce544c6_17 : Rule := ⟨"建设工程项目附属绿化工程设计方案，按照基本建设程序审批时", .atEvent, "", .duty, "有城市绿化行政主管部门参加审查"⟩
theorem rule_64d87ce544c6_17 (e : Evidence) :
    favorable (review check_64d87ce544c6_17 e) ↔ supported check_64d87ce544c6_17 e :=
  review_iff check_64d87ce544c6_17 e
example : tests check_64d87ce544c6_17 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
