import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第一条（节选）　为了加强停车场的规划、建设和管理，规范停车服务活动，改善城市交通环境，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》《广西壮族自治区道路交通安全条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba7e7447f6be_1 : Rule :=
  ⟨"加强停车场的规划、建设和管理", "规范停车服务活动", ["改善城市交通环境"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》《广西壮族自治区道路交通安全条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_ba7e7447f6be_1 (e : Evidence) :
    review check_ba7e7447f6be_1 e = .allSupported ↔ aligned check_ba7e7447f6be_1 e :=
  allSupported_iff check_ba7e7447f6be_1 e
example : tests check_ba7e7447f6be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第一条（节选）　为了规范农贸市场建设和经营管理，促进农贸市场健康发展，发挥农贸市场公共服务功能，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_70c63090629f_1 : Rule :=
  ⟨"规范农贸市场建设和经营管理", "促进农贸市场健康发展", ["发挥农贸市场公共服务功能"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_70c63090629f_1 (e : Evidence) :
    review check_70c63090629f_1 e = .allSupported ↔ aligned check_70c63090629f_1 e :=
  allSupported_iff check_70c63090629f_1 e
example : tests check_70c63090629f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第一条（节选）　为了加强本市历史文化街区和历史建筑的保护、管理和利用，继承优秀历史文化遗产，促进城乡建设与历史文化协调发展，根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cea88217bc4f_1 : Rule :=
  ⟨"加强本市历史文化街区和历史建筑的保护、管理和利用", "继承优秀历史文化遗产", ["促进城乡建设与历史文化协调发展"], (some "根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_cea88217bc4f_1 (e : Evidence) :
    review check_cea88217bc4f_1 e = .allSupported ↔ aligned check_cea88217bc4f_1 e :=
  allSupported_iff check_cea88217bc4f_1 e
example : tests check_cea88217bc4f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文节选
第一条（节选）　为了规范户外广告设置管理，维护市容环境，保障公共安全，提升城市品质，根据《中华人民共和国广告法》、《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dbce7bd39cdd_1 : Rule :=
  ⟨"规范户外广告设置管理", "维护市容环境", ["保障公共安全", "提升城市品质"], (some "根据《中华人民共和国广告法》、《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_dbce7bd39cdd_1 (e : Evidence) :
    review check_dbce7bd39cdd_1 e = .allSupported ↔ aligned check_dbce7bd39cdd_1 e :=
  allSupported_iff check_dbce7bd39cdd_1 e
example : tests check_dbce7bd39cdd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第一条（节选）　为了推动碳酸钙产业高端化、智能化、绿色化发展，加快全产业链优化升级，实现高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_611785c54e3e_1 : Rule :=
  ⟨"推动碳酸钙产业高端化、智能化、绿色化发展", "加快全产业链优化升级", ["实现高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_611785c54e3e_1 (e : Evidence) :
    review check_611785c54e3e_1 e = .allSupported ↔ aligned check_611785c54e3e_1 e :=
  allSupported_iff check_611785c54e3e_1 e
example : tests check_611785c54e3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第一条（节选）　为了加强秸秆露天禁烧和综合利用工作，防治大气污染，保护生态环境，保障公众健康，根据《中华人民共和国大气污染防治法》《广西壮族自治区大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_40c11a770837_1 : Rule :=
  ⟨"加强秸秆露天禁烧和综合利用工作", "防治大气污染", ["保护生态环境", "保障公众健康"], (some "根据《中华人民共和国大气污染防治法》《广西壮族自治区大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_40c11a770837_1 (e : Evidence) :
    review check_40c11a770837_1 e = .allSupported ↔ aligned check_40c11a770837_1 e :=
  allSupported_iff check_40c11a770837_1 e
example : tests check_40c11a770837_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量和效率，发挥立法的引领和推动作用，全面推进法治贺州建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_89df44f09412_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量和效率", ["发挥立法的引领和推动作用", "全面推进法治贺州建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_89df44f09412_1 (e : Evidence) :
    review check_89df44f09412_1 e = .allSupported ↔ aligned check_89df44f09412_1 e :=
  allSupported_iff check_89df44f09412_1 e
example : tests check_89df44f09412_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第一条（节选）　为了加强黄姚古镇（以下简称古镇）的保护与管理，继承优秀历史文化遗产，促进经济社会和谐发展，根据有关法律和国务院《风景名胜区条例》《历史文化名城名镇名村保护条例》等法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce885d2d1320_1 : Rule :=
  ⟨"加强黄姚古镇（以下简称古镇）的保护与管理", "继承优秀历史文化遗产", ["促进经济社会和谐发展"], (some "根据有关法律和国务院《风景名胜区条例》《历史文化名城名镇名村保护条例》等法规"), (some "结合实际")⟩
theorem rule_ce885d2d1320_1 (e : Evidence) :
    review check_ce885d2d1320_1 e = .allSupported ↔ aligned check_ce885d2d1320_1 e :=
  allSupported_iff check_ce885d2d1320_1 e
example : tests check_ce885d2d1320_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第一条（节选）　为了加强龟石水库饮用水水源保护，保障饮用水安全，维护公众健康，促进经济社会可持续发展，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》和《广西壮族自治区饮用水水源保护条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_9547c38a30c2_1 : Rule :=
  ⟨"加强龟石水库饮用水水源保护", "保障饮用水安全", ["维护公众健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》和《广西壮族自治区饮用水水源保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9547c38a30c2_1 (e : Evidence) :
    review check_9547c38a30c2_1 e = .allSupported ↔ aligned check_9547c38a30c2_1 e :=
  allSupported_iff check_9547c38a30c2_1 e
example : tests check_9547c38a30c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
