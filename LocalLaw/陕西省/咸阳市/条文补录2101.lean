import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第三十五条（节选）　市、县（市、区）人民政府及其有关部门可以跨行政区域使用科技成果转化财政资金，用于在本市转化科技成果所需的概念验证、小试中试、检验检测、企业孵化等活动。
许可条件与完整事项
-/
def check_736701d5a470_35 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及其有关部门", .none, "跨行政区域使用科技成果转化财政资金，用于在本市转化科技成果所需的概念验证、小试中试、检验检测、企业孵化等活动"⟩
theorem rule_736701d5a470_35 (e : Evidence) :
    review check_736701d5a470_35 e = .allowed ↔ established check_736701d5a470_35 e :=
  established_iff check_736701d5a470_35 e
example : tests check_736701d5a470_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第三十七条（节选）　市、县（市、区）人民政府及其有关部门可以采用科技创新券等方式，支持中小微企业购买检验检测、技术中试、技术中介等创新服务。
许可条件与方式
-/
def check_736701d5a470_37 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及其有关部门", .method "采用科技创新券等方式", "支持中小微企业购买检验检测、技术中试、技术中介等创新服务"⟩
theorem rule_736701d5a470_37 (e : Evidence) :
    review check_736701d5a470_37 e = .allowed ↔ established check_736701d5a470_37 e :=
  established_iff check_736701d5a470_37 e
example : tests check_736701d5a470_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第六条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_6cb0dcf265d9_6 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_6cb0dcf265d9_6 (e : Evidence) :
    review check_6cb0dcf265d9_6 e = .allowed ↔ established check_6cb0dcf265d9_6 e :=
  established_iff check_6cb0dcf265d9_6 e
example : tests check_6cb0dcf265d9_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第十二条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_6cb0dcf265d9_12 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_6cb0dcf265d9_12 (e : Evidence) :
    review check_6cb0dcf265d9_12 e = .allowed ↔ established check_6cb0dcf265d9_12 e :=
  established_iff check_6cb0dcf265d9_12 e
example : tests check_6cb0dcf265d9_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第二十八条（节选）　有关的专门委员会审议和工作委员会审查法规案时，可以邀请其他专门委员会成员、工作委员会的负责人列席会议，发表意见。
许可条件与完整事项
-/
def check_6cb0dcf265d9_28 : Rule := ⟨.may, some "有关的专门委员会审议和工作委员会审查法规案时", none, .none, "邀请其他专门委员会成员、工作委员会的负责人列席会议，发表意见"⟩
theorem rule_6cb0dcf265d9_28 (e : Evidence) :
    review check_6cb0dcf265d9_28 e = .allowed ↔ established check_6cb0dcf265d9_28 e :=
  established_iff check_6cb0dcf265d9_28 e
example : tests check_6cb0dcf265d9_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第六十一条（节选）　市地方性法规根据内容需要，可以分编、章、节、条、款、项、目。
许可条件与完整事项
-/
def check_6cb0dcf265d9_61 : Rule := ⟨.may, some "市地方性法规根据内容需要", none, .none, "分编、章、节、条、款、项、目"⟩
theorem rule_6cb0dcf265d9_61 (e : Evidence) :
    review check_6cb0dcf265d9_61 e = .allowed ↔ established check_6cb0dcf265d9_61 e :=
  established_iff check_6cb0dcf265d9_61 e
example : tests check_6cb0dcf265d9_61 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第六十八条（节选）　市人民政府可以根据法律、行政法规、本省、市的地方性法规，制定地方政府规章。
许可条件与完整事项
-/
def check_6cb0dcf265d9_68 : Rule := ⟨.may, none, some "市人民政府", .none, "根据法律、行政法规、本省、市的地方性法规，制定地方政府规章"⟩
theorem rule_6cb0dcf265d9_68 (e : Evidence) :
    review check_6cb0dcf265d9_68 e = .allowed ↔ established check_6cb0dcf265d9_68 e :=
  established_iff check_6cb0dcf265d9_68 e
example : tests check_6cb0dcf265d9_68 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
