import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第二条（节选）　本条例所称体育设施，是指用于体育竞赛、训练、教学和开展群众性体育活动的场地、建筑物和固定设备，包括向社会开放的公共体育设施和单位内部使用的体育设施。
本法规术语与完整定义的双向比对
-/
def check_d0ae82183e88_2 : Rule :=
  ⟨"体育设施", "用于体育竞赛、训练、教学和开展群众性体育活动的场地、建筑物和固定设备，包括向社会开放的公共体育设施和单位内部使用的体育设施"⟩
theorem rule_d0ae82183e88_2 (e : Review) :
    assess check_d0ae82183e88_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d0ae82183e88_2.term = .yes ∧
      ((e.description check_d0ae82183e88_2.meaning = .yes ∧ e.usage check_d0ae82183e88_2.term = .no) ∨
       (e.description check_d0ae82183e88_2.meaning = .no ∧ e.usage check_d0ae82183e88_2.term = .yes)) :=
  conflict_iff check_d0ae82183e88_2 e
example : tests check_d0ae82183e88_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第五十四条（节选）　本条例所称“违法所得”，是指实施不正当竞争行为的经营额。
本法规术语与完整定义的双向比对
-/
def check_6cd6b81ec9d7_54 : Rule :=
  ⟨"“违法所得”", "实施不正当竞争行为的经营额"⟩
theorem rule_6cd6b81ec9d7_54 (e : Review) :
    assess check_6cd6b81ec9d7_54 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6cd6b81ec9d7_54.term = .yes ∧
      ((e.description check_6cd6b81ec9d7_54.meaning = .yes ∧ e.usage check_6cd6b81ec9d7_54.term = .no) ∨
       (e.description check_6cd6b81ec9d7_54.meaning = .no ∧ e.usage check_6cd6b81ec9d7_54.term = .yes)) :=
  conflict_iff check_6cd6b81ec9d7_54 e
example : tests check_6cd6b81ec9d7_54 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第三条（节选）　本条例所称循环经济，是指在生产、流通和消费等过程中进行减量化、再利用、资源化活动的总称。
本法规术语与完整定义的双向比对
-/
def check_7403c2f65118_3 : Rule :=
  ⟨"循环经济", "在生产、流通和消费等过程中进行减量化、再利用、资源化活动的总称"⟩
theorem rule_7403c2f65118_3 (e : Review) :
    assess check_7403c2f65118_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7403c2f65118_3.term = .yes ∧
      ((e.description check_7403c2f65118_3.meaning = .yes ∧ e.usage check_7403c2f65118_3.term = .no) ∨
       (e.description check_7403c2f65118_3.meaning = .no ∧ e.usage check_7403c2f65118_3.term = .yes)) :=
  conflict_iff check_7403c2f65118_3 e
example : tests check_7403c2f65118_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第三条（节选）　本条例所称地方金融组织，是指依法设立，从事相关地方金融活动的小额贷款公司、各类交易场所、地方金融控股企业、地方资产管理公司、融资担保公司、典当行、融资租赁公司、商业保理公司以及法律、行政法规规定和国务院授权省人民政府监督管理的其他组织等。
本法规术语与完整定义的双向比对
-/
def check_62e00ae2e86d_3 : Rule :=
  ⟨"地方金融组织", "依法设立，从事相关地方金融活动的小额贷款公司、各类交易场所、地方金融控股企业、地方资产管理公司、融资担保公司、典当行、融资租赁公司、商业保理公司以及法律、行政法规规定和国务院授权省人民政府监督管理的其他组织等"⟩
theorem rule_62e00ae2e86d_3 (e : Review) :
    assess check_62e00ae2e86d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_62e00ae2e86d_3.term = .yes ∧
      ((e.description check_62e00ae2e86d_3.meaning = .yes ∧ e.usage check_62e00ae2e86d_3.term = .no) ∨
       (e.description check_62e00ae2e86d_3.meaning = .no ∧ e.usage check_62e00ae2e86d_3.term = .yes)) :=
  conflict_iff check_62e00ae2e86d_3 e
example : tests check_62e00ae2e86d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第三条（节选）　本条例所称地下管线是指城市地面以下用于供水、排水、燃气、热力、电力、通信、广播电视、交通信号、工业等用途的管线及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_18369956bb4f_3 : Rule :=
  ⟨"地下管线", "城市地面以下用于供水、排水、燃气、热力、电力、通信、广播电视、交通信号、工业等用途的管线及其附属设施"⟩
theorem rule_18369956bb4f_3 (e : Review) :
    assess check_18369956bb4f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_18369956bb4f_3.term = .yes ∧
      ((e.description check_18369956bb4f_3.meaning = .yes ∧ e.usage check_18369956bb4f_3.term = .no) ∨
       (e.description check_18369956bb4f_3.meaning = .no ∧ e.usage check_18369956bb4f_3.term = .yes)) :=
  conflict_iff check_18369956bb4f_3 e
example : tests check_18369956bb4f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第二条（节选）　本条例所称海域是指本省行政区域内海岸线向海一侧的水面、水体、海床和底土。
本法规术语与完整定义的双向比对
-/
def check_67c069c82dd8_2 : Rule :=
  ⟨"海域", "本省行政区域内海岸线向海一侧的水面、水体、海床和底土"⟩
theorem rule_67c069c82dd8_2 (e : Review) :
    assess check_67c069c82dd8_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_67c069c82dd8_2.term = .yes ∧
      ((e.description check_67c069c82dd8_2.meaning = .yes ∧ e.usage check_67c069c82dd8_2.term = .no) ∨
       (e.description check_67c069c82dd8_2.meaning = .no ∧ e.usage check_67c069c82dd8_2.term = .yes)) :=
  conflict_iff check_67c069c82dd8_2 e
example : tests check_67c069c82dd8_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第二条（节选）　本条例所称清真食品，是指按照回族等有清真饮食习惯少数民族的风俗屠宰、加工、制作的肉制品和其它食品。
本法规术语与完整定义的双向比对
-/
def check_68f1d18be020_2 : Rule :=
  ⟨"清真食品", "按照回族等有清真饮食习惯少数民族的风俗屠宰、加工、制作的肉制品和其它食品"⟩
theorem rule_68f1d18be020_2 (e : Review) :
    assess check_68f1d18be020_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_68f1d18be020_2.term = .yes ∧
      ((e.description check_68f1d18be020_2.meaning = .yes ∧ e.usage check_68f1d18be020_2.term = .no) ∨
       (e.description check_68f1d18be020_2.meaning = .no ∧ e.usage check_68f1d18be020_2.term = .yes)) :=
  conflict_iff check_68f1d18be020_2 e
example : tests check_68f1d18be020_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
