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

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第三十四条（节选）　各级人民政府应当推行行政执法减免责清单制度，依法制定公布减免责清单并实行动态管理。
各级职责
-/
def check_485ca466dd1f_34 : Rule := ⟨.localLevels, "各级人民政府", "推行行政执法减免责清单制度，依法制定公布减免责清单并实行动态管理", false⟩
theorem rule_485ca466dd1f_34 (xs : List Entry) :
    review check_485ca466dd1f_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_485ca466dd1f_34 x :=
  witness _ _
example : tests check_485ca466dd1f_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第六条（节选）　村民委员会、居民委员会应当协助政府及其相关部门做好生活垃圾分类管理工作，动员、指导、督促辖区内的单位和个人按照规定开展生活垃圾分类活动。
村居委员会职责
-/
def check_6bcbf1f710e4_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助政府及其相关部门做好生活垃圾分类管理工作，动员、指导、督促辖区内的单位和个人按照规定开展生活垃圾分类活动", false⟩
theorem rule_6bcbf1f710e4_6 (xs : List Entry) :
    review check_6bcbf1f710e4_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6bcbf1f710e4_6 x :=
  witness _ _
example : tests check_6bcbf1f710e4_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第四条（节选）　村（居）民委员会应当协助各级人民政府及有关主管部门做好三线管理工作，发现违反三线管理相关情况及时报告。
村居委员会职责
-/
def check_7ff37d4643af_4 : Rule := ⟨.committees, "村（居）民委员会", "协助各级人民政府及有关主管部门做好三线管理工作，发现违反三线管理相关情况及时报告", false⟩
theorem rule_7ff37d4643af_4 (xs : List Entry) :
    review check_7ff37d4643af_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ff37d4643af_4 x :=
  witness _ _
example : tests check_7ff37d4643af_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第四条（节选）　村（居）民委员会应当协助人民政府及有关部门做好基层公共卫生服务工作，加强公共卫生委员会建设，配合基层医疗卫生机构做好基层公共卫生服务工作。
村居委员会职责
-/
def check_e4d13a3da7b5_4 : Rule := ⟨.committees, "村（居）民委员会", "协助人民政府及有关部门做好基层公共卫生服务工作，加强公共卫生委员会建设，配合基层医疗卫生机构做好基层公共卫生服务工作", false⟩
theorem rule_e4d13a3da7b5_4 (xs : List Entry) :
    review check_e4d13a3da7b5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4d13a3da7b5_4 x :=
  witness _ _
example : tests check_e4d13a3da7b5_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第五条（节选）　村民委员会、居民委员会应当协助开展扬尘污染防治工作。
村居委员会职责
-/
def check_6f3808e8ec6e_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助开展扬尘污染防治工作", false⟩
theorem rule_6f3808e8ec6e_5 (xs : List Entry) :
    review check_6f3808e8ec6e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f3808e8ec6e_5 x :=
  witness _ _
example : tests check_6f3808e8ec6e_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第五条（节选）　村民委员会、居民委员会应当加强文明行为的宣传、教育和引导，协助做好文明行为促进工作。
村居委员会职责
-/
def check_91b5f1221b2f_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强文明行为的宣传、教育和引导，协助做好文明行为促进工作", false⟩
theorem rule_91b5f1221b2f_5 (xs : List Entry) :
    review check_91b5f1221b2f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91b5f1221b2f_5 x :=
  witness _ _
example : tests check_91b5f1221b2f_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第二十五条（节选）　各级人民政府及有关部门、精神文明建设委员会办事机构应当建立新时代文明实践活动体系，利用新时代文明实践中心（所、站），发展文明实践志愿者队伍，开展文明实践活动，引导和促进文明行为。
各级职责
-/
def check_91b5f1221b2f_25 : Rule := ⟨.localLevels, "各级人民政府及有关部门、精神文明建设委员会办事机构", "建立新时代文明实践活动体系，利用新时代文明实践中心（所、站），发展文明实践志愿者队伍，开展文明实践活动，引导和促进文明行为", false⟩
theorem rule_91b5f1221b2f_25 (xs : List Entry) :
    review check_91b5f1221b2f_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91b5f1221b2f_25 x :=
  witness _ _
example : tests check_91b5f1221b2f_25 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第四条（节选）　村（居）民委员会应当协助各级人民政府开展水生态环境保护工作。
村居委员会职责
-/
def check_bf13a5c89a4c_4 : Rule := ⟨.committees, "村（居）民委员会", "协助各级人民政府开展水生态环境保护工作", false⟩
theorem rule_bf13a5c89a4c_4 (xs : List Entry) :
    review check_bf13a5c89a4c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf13a5c89a4c_4 x :=
  witness _ _
example : tests check_bf13a5c89a4c_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第二十一条（节选）　任何单位和个人不得擅自填堵或者覆盖河道、渠道。
普遍禁止
-/
def check_bf13a5c89a4c_21 : Rule := ⟨.publicActors, "任何单位和个人", "擅自填堵或者覆盖河道、渠道", true⟩
theorem rule_bf13a5c89a4c_21 (xs : List Entry) :
    review check_bf13a5c89a4c_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf13a5c89a4c_21 x :=
  witness _ _
example : tests check_bf13a5c89a4c_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第二十三条（节选）　任何单位和个人不得破坏电力设施保护标志和安全标志。
普遍禁止
-/
def check_0a0db946e73b_23 : Rule := ⟨.publicActors, "任何单位和个人", "破坏电力设施保护标志和安全标志", true⟩
theorem rule_0a0db946e73b_23 (xs : List Entry) :
    review check_0a0db946e73b_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a0db946e73b_23 x :=
  witness _ _
example : tests check_0a0db946e73b_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
