import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文节选
第二十二条（节选）　领养犬只的，应当依照本条例规定办理登记。
条件履责分支核对
-/
def check_72b2bba249e7_22 : Rule := ⟨"领养犬只的", .caseFact, "", .duty, "依照本条例规定办理登记"⟩
theorem rule_72b2bba249e7_22 (e : Evidence) :
    favorable (review check_72b2bba249e7_22 e) ↔ supported check_72b2bba249e7_22 e :=
  review_iff check_72b2bba249e7_22 e
example : tests check_72b2bba249e7_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第十三条（节选）　实行规模化供水的，水行政主管部门应当与供水单位签订运营服务协议，明确供水有关服务范围、标准、规范、要求以及供水工程的管护运营、服务评价、退出机制等事项。
条件履责分支核对
-/
def check_0f646405c291_13 : Rule := ⟨"实行规模化供水的", .caseFact, "水行政主管部门", .duty, "与供水单位签订运营服务协议，明确供水有关服务范围、标准、规范、要求以及供水工程的管护运营、服务评价、退出机制等事项"⟩
theorem rule_0f646405c291_13 (e : Evidence) :
    favorable (review check_0f646405c291_13 e) ↔ supported check_0f646405c291_13 e :=
  review_iff check_0f646405c291_13 e
example : tests check_0f646405c291_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第三十二条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_eda75d09a9c1_32 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_eda75d09a9c1_32 (e : Evidence) :
    favorable (review check_eda75d09a9c1_32 e) ↔ supported check_eda75d09a9c1_32 e :=
  review_iff check_eda75d09a9c1_32 e
example : tests check_eda75d09a9c1_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第三十七条（节选）　法规案专业性较强、有关问题存在重大意见分歧或者涉及利益关系重大调整，需要进行论证、听证的，应当召开论证会、听证会，听取基层群体代表、专家、部门和市人民代表大会代表等方面的意见。
条件履责分支核对
-/
def check_eda75d09a9c1_37 : Rule := ⟨"法规案专业性较强、有关问题存在重大意见分歧或者涉及利益关系重大调整，需要进行论证、听证的", .caseFact, "", .duty, "召开论证会、听证会，听取基层群体代表、专家、部门和市人民代表大会代表等方面的意见"⟩
theorem rule_eda75d09a9c1_37 (e : Evidence) :
    favorable (review check_eda75d09a9c1_37 e) ↔ supported check_eda75d09a9c1_37 e :=
  review_iff check_eda75d09a9c1_37 e
example : tests check_eda75d09a9c1_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第五十六条（节选）　经市人民代表大会表决未获通过的法规案，提案人重新提出的，应当提请市人民代表大会审议决定。
条件履责分支核对
-/
def check_eda75d09a9c1_56 : Rule := ⟨"经市人民代表大会表决未获通过的法规案，提案人重新提出的", .caseFact, "", .duty, "提请市人民代表大会审议决定"⟩
theorem rule_eda75d09a9c1_56 (e : Evidence) :
    favorable (review check_eda75d09a9c1_56 e) ↔ supported check_eda75d09a9c1_56 e :=
  review_iff check_eda75d09a9c1_56 e
example : tests check_eda75d09a9c1_56 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第七十五条（节选）　市容市貌主管部门和其他管理部门及其执法人员违法行使职权，损害公民、法人或者其他组织合法权益的，应当依法赔偿。
条件履责分支核对
-/
def check_acb4bdf41d93_75 : Rule := ⟨"市容市貌主管部门和其他管理部门及其执法人员违法行使职权，损害公民、法人或者其他组织合法权益的", .caseFact, "", .duty, "依法赔偿"⟩
theorem rule_acb4bdf41d93_75 (e : Evidence) :
    favorable (review check_acb4bdf41d93_75 e) ↔ supported check_acb4bdf41d93_75 e :=
  review_iff check_acb4bdf41d93_75 e
example : tests check_acb4bdf41d93_75 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第三十三条（节选）　负有革命旧址保护监督职责的部门，在执法过程中发现违法行为涉嫌犯罪的，应当依法移送有关部门。
条件履责分支核对
-/
def check_424ec1f04578_33 : Rule := ⟨"负有革命旧址保护监督职责的部门，在执法过程中发现违法行为涉嫌犯罪的", .caseFact, "", .duty, "依法移送有关部门"⟩
theorem rule_424ec1f04578_33 (e : Evidence) :
    favorable (review check_424ec1f04578_33 e) ↔ supported check_424ec1f04578_33 e :=
  review_iff check_424ec1f04578_33 e
example : tests check_424ec1f04578_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第三十九条（节选）　人民检察院在履行职责中发现政府或者负有生态环境保护监督管理职责的部门、机构违法行使职权或者不作为，给国家造成损失或者损害社会公共利益的，可以依法提起诉讼。
条件授权分支核对
-/
def check_58458c5574c3_39 : Rule := ⟨"人民检察院在履行职责中发现政府或者负有生态环境保护监督管理职责的部门、机构违法行使职权或者不作为，给国家造成损失或者损害社会公共利益的", .caseFact, "", .permission, "依法提起诉讼"⟩
theorem rule_58458c5574c3_39 (e : Evidence) :
    favorable (review check_58458c5574c3_39 e) ↔ supported check_58458c5574c3_39 e :=
  review_iff check_58458c5574c3_39 e
example : tests check_58458c5574c3_39 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第三十二条（节选）　在文化生态保护区内新建、改造或者修缮建（构）筑物的，应当符合规划，尊重该区域的历史文化，并与传统风貌相一致。
条件履责分支核对
-/
def check_1a8d9de1585a_32 : Rule := ⟨"在文化生态保护区内新建、改造或者修缮建（构）筑物的", .caseFact, "", .duty, "符合规划，尊重该区域的历史文化，并与传统风貌相一致"⟩
theorem rule_1a8d9de1585a_32 (e : Evidence) :
    favorable (review check_1a8d9de1585a_32 e) ↔ supported check_1a8d9de1585a_32 e :=
  review_iff check_1a8d9de1585a_32 e
example : tests check_1a8d9de1585a_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
