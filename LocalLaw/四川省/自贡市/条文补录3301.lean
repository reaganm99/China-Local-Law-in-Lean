import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第二十四条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4fb45ad8b517_24 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_4fb45ad8b517_24 (e : Evidence) :
    review check_4fb45ad8b517_24 e = .refer ↔ directs check_4fb45ad8b517_24 e :=
  refer_iff check_4fb45ad8b517_24 e
example : tests check_4fb45ad8b517_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第八条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_ae10cae5e257_8 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_ae10cae5e257_8 (e : Evidence) :
    review check_ae10cae5e257_8 e = .refer ↔ directs check_ae10cae5e257_8 e :=
  refer_iff check_ae10cae5e257_8 e
example : tests check_ae10cae5e257_8 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第十条（节选）　法律、法规对特殊工程审批另有规定的，从其规定。
另有规定转致核对
-/
def check_998a481e4706_10 : Rule := ⟨"", "法律、法规对特殊工程审批", "另有规定", .alternative⟩
theorem rule_998a481e4706_10 (e : Evidence) :
    review check_998a481e4706_10 e = .refer ↔ directs check_998a481e4706_10 e :=
  refer_iff check_998a481e4706_10 e
example : tests check_998a481e4706_10 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第二十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0c4a4018ba94_26 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_0c4a4018ba94_26 (e : Evidence) :
    review check_0c4a4018ba94_26 e = .refer ↔ directs check_0c4a4018ba94_26 e :=
  refer_iff check_0c4a4018ba94_26 e
example : tests check_0c4a4018ba94_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第二十七条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_270f8c71081a_27 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_270f8c71081a_27 (e : Evidence) :
    review check_270f8c71081a_27 e = .refer ↔ directs check_270f8c71081a_27 e :=
  refer_iff check_270f8c71081a_27 e
example : tests check_270f8c71081a_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第三十四条（节选）　本市行政区域内与恐龙同时代的鱼类、两栖类、龟鳖类、蛇颈龙类、鳄类、翼龙类等重要的古脊椎动物化石以及大型古植物化石的保护管理，法律法规已有规定的，从其规定；
已有规定转致核对
-/
def check_270f8c71081a_34 : Rule := ⟨"本市行政区域内与恐龙同时代的鱼类、两栖类、龟鳖类、蛇颈龙类、鳄类、翼龙类等重要的古脊椎动物化石以及大型古植物化石的保护管理，", "法律法规", "已有规定", .existing⟩
theorem rule_270f8c71081a_34 (e : Evidence) :
    review check_270f8c71081a_34 e = .refer ↔ directs check_270f8c71081a_34 e :=
  refer_iff check_270f8c71081a_34 e
example : tests check_270f8c71081a_34 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第四十四条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7e556fc8ed1b_44 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_7e556fc8ed1b_44 (e : Evidence) :
    review check_7e556fc8ed1b_44 e = .refer ↔ directs check_7e556fc8ed1b_44 e :=
  refer_iff check_7e556fc8ed1b_44 e
example : tests check_7e556fc8ed1b_44 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第三十条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_82603b88909e_30 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_82603b88909e_30 (e : Evidence) :
    review check_82603b88909e_30 e = .refer ↔ directs check_82603b88909e_30 e :=
  refer_iff check_82603b88909e_30 e
example : tests check_82603b88909e_30 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
