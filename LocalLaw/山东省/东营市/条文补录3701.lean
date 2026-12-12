import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第四十一条（节选）　在重点管理区，本条例实施前已饲养的超出限养数量的非禁养犬只，养犬人自本条例实施之日起一个月内办理养犬登记的，可以继续饲养。
条件授权分支核对
-/
def check_9ef7b94ca5c5_41 : Rule := ⟨"在重点管理区，本条例实施前已饲养的超出限养数量的非禁养犬只，养犬人自本条例实施之日起一个月内办理养犬登记的", .caseFact, "", .permission, "继续饲养"⟩
theorem rule_9ef7b94ca5c5_41 (e : Evidence) :
    favorable (review check_9ef7b94ca5c5_41 e) ↔ supported check_9ef7b94ca5c5_41 e :=
  review_iff check_9ef7b94ca5c5_41 e
example : tests check_9ef7b94ca5c5_41 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第三十一条（节选）　在使用期限内，因国家建设需要拆除的，应当在规定期限内自行拆除并清理现场。
条件履责分支核对
-/
def check_4a91a1a6dd0d_31 : Rule := ⟨"在使用期限内，因国家建设需要拆除的", .caseFact, "", .duty, "在规定期限内自行拆除并清理现场"⟩
theorem rule_4a91a1a6dd0d_31 (e : Evidence) :
    favorable (review check_4a91a1a6dd0d_31 e) ↔ supported check_4a91a1a6dd0d_31 e :=
  review_iff check_4a91a1a6dd0d_31 e
example : tests check_4a91a1a6dd0d_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第十二条（节选）　新建、改建、扩建工程项目的供水设施，对水压要求超过城市公共供水管网服务压力时，应当配套建设二次供水设施。
当时履责分支核对
-/
def check_b2664fadfd5f_12 : Rule := ⟨"新建、改建、扩建工程项目的供水设施，对水压要求超过城市公共供水管网服务压力时", .atEvent, "", .duty, "配套建设二次供水设施"⟩
theorem rule_b2664fadfd5f_12 (e : Evidence) :
    favorable (review check_b2664fadfd5f_12 e) ↔ supported check_b2664fadfd5f_12 e :=
  review_iff check_b2664fadfd5f_12 e
example : tests check_b2664fadfd5f_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第四十三条（节选）　市、县（区）精神文明建设工作机构对于有关单位未履行文明行为规范实施工作职责的，可以会同有关主管部门发出提示函，要求其限期改正。
条件授权分支核对
-/
def check_e77ecc27275b_43 : Rule := ⟨"市、县（区）精神文明建设工作机构对于有关单位未履行文明行为规范实施工作职责的", .caseFact, "", .permission, "会同有关主管部门发出提示函，要求其限期改正"⟩
theorem rule_e77ecc27275b_43 (e : Evidence) :
    favorable (review check_e77ecc27275b_43 e) ↔ supported check_e77ecc27275b_43 e :=
  review_iff check_e77ecc27275b_43 e
example : tests check_e77ecc27275b_43 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第三十九条（节选）　临时性出海人员出海前，应当接受海上交通安全教育，确保掌握必要的安全和救生知识。
事前履责分支核对
-/
def check_2e3bed6c48d0_39 : Rule := ⟨"临时性出海人员出海前", .before, "", .duty, "接受海上交通安全教育，确保掌握必要的安全和救生知识"⟩
theorem rule_2e3bed6c48d0_39 (e : Evidence) :
    favorable (review check_2e3bed6c48d0_39 e) ↔ supported check_2e3bed6c48d0_39 e :=
  review_iff check_2e3bed6c48d0_39 e
example : tests check_2e3bed6c48d0_39 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第二十四条（节选）　因生态保护等公共利益需要，造成湿地所有者或者使用者合法权益受到损害的，县级以上人民政府应当给予合理补偿。
条件履责分支核对
-/
def check_68bcc2768834_24 : Rule := ⟨"因生态保护等公共利益需要，造成湿地所有者或者使用者合法权益受到损害的", .caseFact, "县级以上人民政府", .duty, "给予合理补偿"⟩
theorem rule_68bcc2768834_24 (e : Evidence) :
    favorable (review check_68bcc2768834_24 e) ↔ supported check_68bcc2768834_24 e :=
  review_iff check_68bcc2768834_24 e
example : tests check_68bcc2768834_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
