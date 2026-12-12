import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第七条（节选）　专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_d3f3ca786257_7 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_d3f3ca786257_7 (e : Evidence) :
    review check_d3f3ca786257_7 e = .allowed ↔ established check_d3f3ca786257_7 e :=
  established_iff check_d3f3ca786257_7 e
example : tests check_d3f3ca786257_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第二十四条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_d3f3ca786257_24 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_d3f3ca786257_24 (e : Evidence) :
    review check_d3f3ca786257_24 e = .allowed ↔ established check_d3f3ca786257_24 e :=
  established_iff check_d3f3ca786257_24 e
example : tests check_d3f3ca786257_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第五十九条（节选）　市人民代表大会及其常务委员会根据长株潭等区域协调发展的需要，可以与其他设区的市协同制定地方性法规。
许可条件与完整事项
-/
def check_d3f3ca786257_59 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据长株潭等区域协调发展的需要", none, .none, "与其他设区的市协同制定地方性法规"⟩
theorem rule_d3f3ca786257_59 (e : Evidence) :
    review check_d3f3ca786257_59 e = .allowed ↔ established check_d3f3ca786257_59 e :=
  established_iff check_d3f3ca786257_59 e
example : tests check_d3f3ca786257_59 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第十条（节选）　市人民政府可以根据大气环境质量状况，提请省人民政府批准，提前执行国家机动车大气污染物排放标准中相应阶段排放限值。
许可条件与依据
-/
def check_007f4facfc71_10 : Rule := ⟨.may, none, some "市人民政府", .basis "根据大气环境质量状况", "提请省人民政府批准，提前执行国家机动车大气污染物排放标准中相应阶段排放限值"⟩
theorem rule_007f4facfc71_10 (e : Evidence) :
    review check_007f4facfc71_10 e = .allowed ↔ established check_007f4facfc71_10 e :=
  established_iff check_007f4facfc71_10 e
example : tests check_007f4facfc71_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第四十八条（节选）　根据长株潭两型社会建设要求，市人民政府可以探索与株洲市、湘潭市人民政府在适当区域统筹规划建设生活垃圾处理设施，减少重复建设，提高区域生态环境质量。
许可条件与完整事项
-/
def check_9a13eacbc090_48 : Rule := ⟨.may, some "根据长株潭两型社会建设要求", some "市人民政府", .none, "探索与株洲市、湘潭市人民政府在适当区域统筹规划建设生活垃圾处理设施，减少重复建设，提高区域生态环境质量"⟩
theorem rule_9a13eacbc090_48 (e : Evidence) :
    review check_9a13eacbc090_48 e = .allowed ↔ established check_9a13eacbc090_48 e :=
  established_iff check_9a13eacbc090_48 e
example : tests check_9a13eacbc090_48 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第四十九条（节选）　市人民政府可以协同株洲市、湘潭市人民政府统筹规划符合各自城市功能、产业发展导向的可回收物回收利用项目和产业链建设，避免重复投资，提高可回收物回收利用的产业化水平。
许可条件与完整事项
-/
def check_9a13eacbc090_49 : Rule := ⟨.may, none, some "市人民政府", .none, "协同株洲市、湘潭市人民政府统筹规划符合各自城市功能、产业发展导向的可回收物回收利用项目和产业链建设，避免重复投资，提高可回收物回收利用的产业化水平"⟩
theorem rule_9a13eacbc090_49 (e : Evidence) :
    review check_9a13eacbc090_49 e = .allowed ↔ established check_9a13eacbc090_49 e :=
  established_iff check_9a13eacbc090_49 e
example : tests check_9a13eacbc090_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第五十条（节选）　市人民政府可以协同株洲市、湘潭市人民政府推动生活垃圾资源化利用标准、工艺、产品等重大项目研究攻关，促进区域生活垃圾减量化、资源化、无害化。
许可条件与完整事项
-/
def check_9a13eacbc090_50 : Rule := ⟨.may, none, some "市人民政府", .none, "协同株洲市、湘潭市人民政府推动生活垃圾资源化利用标准、工艺、产品等重大项目研究攻关，促进区域生活垃圾减量化、资源化、无害化"⟩
theorem rule_9a13eacbc090_50 (e : Evidence) :
    review check_9a13eacbc090_50 e = .allowed ↔ established check_9a13eacbc090_50 e :=
  established_iff check_9a13eacbc090_50 e
example : tests check_9a13eacbc090_50 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第五十三条（节选）　市人民政府可以协同株洲市、湘潭市人民政府建立生活垃圾协作处理和生活垃圾减量化、资源化、无害化经验推广机制，提升长株潭两型社会建设影响力。
许可条件与完整事项
-/
def check_9a13eacbc090_53 : Rule := ⟨.may, none, some "市人民政府", .none, "协同株洲市、湘潭市人民政府建立生活垃圾协作处理和生活垃圾减量化、资源化、无害化经验推广机制，提升长株潭两型社会建设影响力"⟩
theorem rule_9a13eacbc090_53 (e : Evidence) :
    review check_9a13eacbc090_53 e = .allowed ↔ established check_9a13eacbc090_53 e :=
  established_iff check_9a13eacbc090_53 e
example : tests check_9a13eacbc090_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第五条（节选）　市、县（市、区）人民政府可以聘请具有较高政治素质、熟悉法律的人员担任特邀行政执法监督员，参与行政执法监督工作。
许可条件与完整事项
-/
def check_ad31adc68c0c_5 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "聘请具有较高政治素质、熟悉法律的人员担任特邀行政执法监督员，参与行政执法监督工作"⟩
theorem rule_ad31adc68c0c_5 (e : Evidence) :
    review check_ad31adc68c0c_5 e = .allowed ↔ established check_ad31adc68c0c_5 e :=
  established_iff check_ad31adc68c0c_5 e
example : tests check_ad31adc68c0c_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
