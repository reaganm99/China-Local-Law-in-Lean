import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第十六条（节选）　支持企业、科研院所建设产业知识产权运营中心，推进自治区科技成果产业化进程。
政策表述与事项
-/
def check_732d5ae21aba_16 : Rule := ⟨"", [.support], .none, "企业、科研院所建设产业知识产权运营中心，推进自治区科技成果产业化进程"⟩
theorem rule_732d5ae21aba_16 (e : Evidence) (cs : List Claim) :
    review check_732d5ae21aba_16 e cs = .matchesText ↔ applies check_732d5ae21aba_16 e cs :=
  matches_iff check_732d5ae21aba_16 e cs
example : tests check_732d5ae21aba_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第十九条（节选）　鼓励和支持企业、高等院校、科研院所建立专利转移转化机构，在国家和自治区确定的重点领域加强基础研究和原始创新，推动创新成果及时转化为高价值专利，促进专利成果实施和运用，提升专利运用效益。
政策表述与事项
-/
def check_732d5ae21aba_19 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等院校、科研院所建立专利转移转化机构，在国家和自治区确定的重点领域加强基础研究和原始创新，推动创新成果及时转化为高价值专利，促进专利成果实施和运用，提升专利运用效益"⟩
theorem rule_732d5ae21aba_19 (e : Evidence) (cs : List Claim) :
    review check_732d5ae21aba_19 e cs = .matchesText ↔ applies check_732d5ae21aba_19 e cs :=
  matches_iff check_732d5ae21aba_19 e cs
example : tests check_732d5ae21aba_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第二十条（节选）　鼓励和支持专利权人进行专利开放许可，促进专利资源的共享和转化运用。
政策表述与事项
-/
def check_732d5ae21aba_20 : Rule := ⟨"", [.encourage, .support], .none, "专利权人进行专利开放许可，促进专利资源的共享和转化运用"⟩
theorem rule_732d5ae21aba_20 (e : Evidence) (cs : List Claim) :
    review check_732d5ae21aba_20 e cs = .matchesText ↔ applies check_732d5ae21aba_20 e cs :=
  matches_iff check_732d5ae21aba_20 e cs
example : tests check_732d5ae21aba_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第二十一条（节选）　鼓励中小企业通过出资入股、收购股权、认购可转债、股权置换等方式，参与国有企业改制重组、合资经营、股权多元化改革和国有控股上市公司增资扩股，组建混合所有制企业。
政策表述与事项
-/
def check_f5d37619ae8b_21 : Rule := ⟨"", [.encourage], .none, "中小企业通过出资入股、收购股权、认购可转债、股权置换等方式，参与国有企业改制重组、合资经营、股权多元化改革和国有控股上市公司增资扩股，组建混合所有制企业"⟩
theorem rule_f5d37619ae8b_21 (e : Evidence) (cs : List Claim) :
    review check_f5d37619ae8b_21 e cs = .matchesText ↔ applies check_f5d37619ae8b_21 e cs :=
  matches_iff check_f5d37619ae8b_21 e cs
example : tests check_f5d37619ae8b_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第四十五条（节选）　鼓励职业院校根据中小企业发展需求，及时调整专业，培养专业技能人才。
政策表述与事项
-/
def check_f5d37619ae8b_45 : Rule := ⟨"", [.encourage], .none, "职业院校根据中小企业发展需求，及时调整专业，培养专业技能人才"⟩
theorem rule_f5d37619ae8b_45 (e : Evidence) (cs : List Claim) :
    review check_f5d37619ae8b_45 e cs = .matchesText ↔ applies check_f5d37619ae8b_45 e cs :=
  matches_iff check_f5d37619ae8b_45 e cs
example : tests check_f5d37619ae8b_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第十九条（节选）　鼓励开发区实施煤改气或者可再生能源替代化石能源，推进余热余压梯级利用，建设生产用热热源以及热网，推广集中供热和制冷，淘汰分散锅炉。
政策表述与事项
-/
def check_53686dbd0bf8_19 : Rule := ⟨"", [.encourage], .none, "开发区实施煤改气或者可再生能源替代化石能源，推进余热余压梯级利用，建设生产用热热源以及热网，推广集中供热和制冷，淘汰分散锅炉"⟩
theorem rule_53686dbd0bf8_19 (e : Evidence) (cs : List Claim) :
    review check_53686dbd0bf8_19 e cs = .matchesText ↔ applies check_53686dbd0bf8_19 e cs :=
  matches_iff check_53686dbd0bf8_19 e cs
example : tests check_53686dbd0bf8_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第十条（节选）　鼓励支持有条件的地区和用人主体开展人才体制机制改革先行先试，创造可复制推广的经验。
政策表述与资格
-/
def check_1ae0a7d47f2d_10 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "地区和用人主体开展人才体制机制改革先行先试，创造可复制推广的经验"⟩
theorem rule_1ae0a7d47f2d_10 (e : Evidence) (cs : List Claim) :
    review check_1ae0a7d47f2d_10 e cs = .matchesText ↔ applies check_1ae0a7d47f2d_10 e cs :=
  matches_iff check_1ae0a7d47f2d_10 e cs
example : tests check_1ae0a7d47f2d_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第十四条（节选）　鼓励和支持区内高校加强与国内外高水平大学开展人才培养、交流合作，扶持高等学校优势特色学科发展，注重新兴学科和交叉学科，推动新工科、新医科、新农科、新文科等建设，构建高水平人才培养体系。
政策表述与事项
-/
def check_1ae0a7d47f2d_14 : Rule := ⟨"", [.encourage, .support], .none, "区内高校加强与国内外高水平大学开展人才培养、交流合作，扶持高等学校优势特色学科发展，注重新兴学科和交叉学科，推动新工科、新医科、新农科、新文科等建设，构建高水平人才培养体系"⟩
theorem rule_1ae0a7d47f2d_14 (e : Evidence) (cs : List Claim) :
    review check_1ae0a7d47f2d_14 e cs = .matchesText ↔ applies check_1ae0a7d47f2d_14 e cs :=
  matches_iff check_1ae0a7d47f2d_14 e cs
example : tests check_1ae0a7d47f2d_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第二十八条（节选）　鼓励金融机构与供销合作社开展合作，为农牧业经营主体生产生活提供综合普惠金融服务。
政策表述与事项
-/
def check_a4a016223cd9_28 : Rule := ⟨"", [.encourage], .none, "金融机构与供销合作社开展合作，为农牧业经营主体生产生活提供综合普惠金融服务"⟩
theorem rule_a4a016223cd9_28 (e : Evidence) (cs : List Claim) :
    review check_a4a016223cd9_28 e cs = .matchesText ↔ applies check_a4a016223cd9_28 e cs :=
  matches_iff check_a4a016223cd9_28 e cs
example : tests check_a4a016223cd9_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第八条（节选）　鼓励和支持企业联合研究开发机构、高等院校建立以企业为主体的研究开发平台，为科技成果转化提供共性技术研究开发、中间试验、工业性试验、工程化开发等服务，提高科技成果成熟度，优化科技成果市场供给。
政策表述与事项
-/
def check_f430d07044b0_8 : Rule := ⟨"", [.encourage, .support], .none, "企业联合研究开发机构、高等院校建立以企业为主体的研究开发平台，为科技成果转化提供共性技术研究开发、中间试验、工业性试验、工程化开发等服务，提高科技成果成熟度，优化科技成果市场供给"⟩
theorem rule_f430d07044b0_8 (e : Evidence) (cs : List Claim) :
    review check_f430d07044b0_8 e cs = .matchesText ↔ applies check_f430d07044b0_8 e cs :=
  matches_iff check_f430d07044b0_8 e cs
example : tests check_f430d07044b0_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第二十一条（节选）　鼓励科技成果转化专业服务机构和科技社团开展跨区域、跨境的科技成果转化服务，引进、消化、吸收区外和境外先进技术。
政策表述与事项
-/
def check_f430d07044b0_21 : Rule := ⟨"", [.encourage], .none, "科技成果转化专业服务机构和科技社团开展跨区域、跨境的科技成果转化服务，引进、消化、吸收区外和境外先进技术"⟩
theorem rule_f430d07044b0_21 (e : Evidence) (cs : List Claim) :
    review check_f430d07044b0_21 e cs = .matchesText ↔ applies check_f430d07044b0_21 e cs :=
  matches_iff check_f430d07044b0_21 e cs
example : tests check_f430d07044b0_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第九条（节选）　鼓励和支持社会力量通过投资开发、产业共建、文化教育、人才培养、科技推广、旅游开发、捐资捐助等方式，参与促进边境地区高质量发展工作。
政策表述与事项
-/
def check_03e33d7493e5_9 : Rule := ⟨"", [.encourage, .support], .none, "社会力量通过投资开发、产业共建、文化教育、人才培养、科技推广、旅游开发、捐资捐助等方式，参与促进边境地区高质量发展工作"⟩
theorem rule_03e33d7493e5_9 (e : Evidence) (cs : List Claim) :
    review check_03e33d7493e5_9 e cs = .matchesText ↔ applies check_03e33d7493e5_9 e cs :=
  matches_iff check_03e33d7493e5_9 e cs
example : tests check_03e33d7493e5_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第三十九条（节选）　支持边境地区创建全域全季旅游示范区，推动旅游业差异化协同发展。
政策表述与事项
-/
def check_03e33d7493e5_39 : Rule := ⟨"", [.support], .none, "边境地区创建全域全季旅游示范区，推动旅游业差异化协同发展"⟩
theorem rule_03e33d7493e5_39 (e : Evidence) (cs : List Claim) :
    review check_03e33d7493e5_39 e cs = .matchesText ↔ applies check_03e33d7493e5_39 e cs :=
  matches_iff check_03e33d7493e5_39 e cs
example : tests check_03e33d7493e5_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第四十九条（节选）　鼓励社会资本和社会力量参与边境地区基本公共服务项目建设和运营，采用政府购买服务等方式，提升边境地区基本公共服务供给质量和效率。
政策表述与事项
-/
def check_03e33d7493e5_49 : Rule := ⟨"", [.encourage], .none, "社会资本和社会力量参与边境地区基本公共服务项目建设和运营，采用政府购买服务等方式，提升边境地区基本公共服务供给质量和效率"⟩
theorem rule_03e33d7493e5_49 (e : Evidence) (cs : List Claim) :
    review check_03e33d7493e5_49 e cs = .matchesText ↔ applies check_03e33d7493e5_49 e cs :=
  matches_iff check_03e33d7493e5_49 e cs
example : tests check_03e33d7493e5_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第二十四条（节选）　鼓励使用先进科学技术手段，开展多学科、多部门合作的监测。
政策表述与事项
-/
def check_853764cc5acd_24 : Rule := ⟨"", [.encourage], .none, "使用先进科学技术手段，开展多学科、多部门合作的监测"⟩
theorem rule_853764cc5acd_24 (e : Evidence) (cs : List Claim) :
    review check_853764cc5acd_24 e cs = .matchesText ↔ applies check_853764cc5acd_24 e cs :=
  matches_iff check_853764cc5acd_24 e cs
example : tests check_853764cc5acd_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第二十二条（节选）　倡导每天健身一小时。
政策表述与事项
-/
def check_1ed447b22618_22 : Rule := ⟨"", [.advocate], .none, "每天健身一小时"⟩
theorem rule_1ed447b22618_22 (e : Evidence) (cs : List Claim) :
    review check_1ed447b22618_22 e cs = .matchesText ↔ applies check_1ed447b22618_22 e cs :=
  matches_iff check_1ed447b22618_22 e cs
example : tests check_1ed447b22618_22 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第三十三条（节选）　鼓励和支持机关、社会团体、企业事业组织和其他组织加强各类体育健身设施的建设，并适时向社会开放。
政策表述与事项
-/
def check_1ed447b22618_33 : Rule := ⟨"", [.encourage, .support], .none, "机关、社会团体、企业事业组织和其他组织加强各类体育健身设施的建设，并适时向社会开放"⟩
theorem rule_1ed447b22618_33 (e : Evidence) (cs : List Claim) :
    review check_1ed447b22618_33 e cs = .matchesText ↔ applies check_1ed447b22618_33 e cs :=
  matches_iff check_1ed447b22618_33 e cs
example : tests check_1ed447b22618_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第四十六条（节选）　倡导公民自愿进行体质测定，及时了解体质状况，科学评价锻炼效果。
政策表述与事项
-/
def check_1ed447b22618_46 : Rule := ⟨"", [.advocate], .none, "公民自愿进行体质测定，及时了解体质状况，科学评价锻炼效果"⟩
theorem rule_1ed447b22618_46 (e : Evidence) (cs : List Claim) :
    review check_1ed447b22618_46 e cs = .matchesText ↔ applies check_1ed447b22618_46 e cs :=
  matches_iff check_1ed447b22618_46 e cs
example : tests check_1ed447b22618_46 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第四十九条（节选）　鼓励和支持科研机构、大中专学校等单位开展全民健身的科学研究、技术开发和社会服务，创编简便易行、科学实用的健身方法。
政策表述与事项
-/
def check_1ed447b22618_49 : Rule := ⟨"", [.encourage, .support], .none, "科研机构、大中专学校等单位开展全民健身的科学研究、技术开发和社会服务，创编简便易行、科学实用的健身方法"⟩
theorem rule_1ed447b22618_49 (e : Evidence) (cs : List Claim) :
    review check_1ed447b22618_49 e cs = .matchesText ↔ applies check_1ed447b22618_49 e cs :=
  matches_iff check_1ed447b22618_49 e cs
example : tests check_1ed447b22618_49 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第五十二条（节选）　鼓励和支持全民健身工作的对外交流与合作，推进民族民间传统体育项目的传播。
政策表述与事项
-/
def check_1ed447b22618_52 : Rule := ⟨"", [.encourage, .support], .none, "全民健身工作的对外交流与合作，推进民族民间传统体育项目的传播"⟩
theorem rule_1ed447b22618_52 (e : Evidence) (cs : List Claim) :
    review check_1ed447b22618_52 e cs = .matchesText ↔ applies check_1ed447b22618_52 e cs :=
  matches_iff check_1ed447b22618_52 e cs
example : tests check_1ed447b22618_52 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第二十一条（节选）　鼓励、引导专业公路养护作业单位参与农村公路养护，推动建立健全农村公路养护长效机制，提高养护专业化水平。
政策表述与事项
-/
def check_4efbf2d4673e_21 : Rule := ⟨"", [.encourage, .guide], .none, "专业公路养护作业单位参与农村公路养护，推动建立健全农村公路养护长效机制，提高养护专业化水平"⟩
theorem rule_4efbf2d4673e_21 (e : Evidence) (cs : List Claim) :
    review check_4efbf2d4673e_21 e cs = .matchesText ↔ applies check_4efbf2d4673e_21 e cs :=
  matches_iff check_4efbf2d4673e_21 e cs
example : tests check_4efbf2d4673e_21 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第二十四条（节选）　鼓励、支持发展邻里互助、亲友相助、志愿服务等互助养老服务模式，提倡健康老年人帮助高龄、失能、独居、空巢、留守、重病、计划生育特殊家庭等老年人。
政策表述与事项
-/
def check_91f81fe3da07_24 : Rule := ⟨"", [.encourage, .support], .none, "发展邻里互助、亲友相助、志愿服务等互助养老服务模式，提倡健康老年人帮助高龄、失能、独居、空巢、留守、重病、计划生育特殊家庭等老年人"⟩
theorem rule_91f81fe3da07_24 (e : Evidence) (cs : List Claim) :
    review check_91f81fe3da07_24 e cs = .matchesText ↔ applies check_91f81fe3da07_24 e cs :=
  matches_iff check_91f81fe3da07_24 e cs
example : tests check_91f81fe3da07_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第三十四条（节选）　鼓励和支持养老机构和其他社会专业机构发挥专业优势，开展社会化的养老顾问服务。
政策表述与事项
-/
def check_91f81fe3da07_34 : Rule := ⟨"", [.encourage, .support], .none, "养老机构和其他社会专业机构发挥专业优势，开展社会化的养老顾问服务"⟩
theorem rule_91f81fe3da07_34 (e : Evidence) (cs : List Claim) :
    review check_91f81fe3da07_34 e cs = .matchesText ↔ applies check_91f81fe3da07_34 e cs :=
  matches_iff check_91f81fe3da07_34 e cs
example : tests check_91f81fe3da07_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第三十六条（节选）　鼓励养老机构为医疗机构入驻提供场地和设施，方便老年人获取医疗服务。
政策表述与事项
-/
def check_91f81fe3da07_36 : Rule := ⟨"", [.encourage], .none, "养老机构为医疗机构入驻提供场地和设施，方便老年人获取医疗服务"⟩
theorem rule_91f81fe3da07_36 (e : Evidence) (cs : List Claim) :
    review check_91f81fe3da07_36 e cs = .matchesText ↔ applies check_91f81fe3da07_36 e cs :=
  matches_iff check_91f81fe3da07_36 e cs
example : tests check_91f81fe3da07_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第六十条（节选）　自治区支持高等院校和中等职业学校开设养老服务相关专业和课程，扩大养老服务相关专业招生规模。
政策表述与事项
-/
def check_91f81fe3da07_60 : Rule := ⟨"自治区", [.support], .none, "高等院校和中等职业学校开设养老服务相关专业和课程，扩大养老服务相关专业招生规模"⟩
theorem rule_91f81fe3da07_60 (e : Evidence) (cs : List Claim) :
    review check_91f81fe3da07_60 e cs = .matchesText ↔ applies check_91f81fe3da07_60 e cs :=
  matches_iff check_91f81fe3da07_60 e cs
example : tests check_91f81fe3da07_60 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第二十八条（节选）　鼓励采取租赁、承包和股份合作等形式，经营管理小型农田水利工程。
政策表述与事项
-/
def check_39abc3102604_28 : Rule := ⟨"", [.encourage], .none, "采取租赁、承包和股份合作等形式，经营管理小型农田水利工程"⟩
theorem rule_39abc3102604_28 (e : Evidence) (cs : List Claim) :
    review check_39abc3102604_28 e cs = .matchesText ↔ applies check_39abc3102604_28 e cs :=
  matches_iff check_39abc3102604_28 e cs
example : tests check_39abc3102604_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第九条（节选）　鼓励在农村牧区公路建设和养护中应用新技术、新材料、新工艺、新设备，提高建设和养护质量。
政策表述与事项
-/
def check_96b796410faf_9 : Rule := ⟨"", [.encourage], .none, "在农村牧区公路建设和养护中应用新技术、新材料、新工艺、新设备，提高建设和养护质量"⟩
theorem rule_96b796410faf_9 (e : Evidence) (cs : List Claim) :
    review check_96b796410faf_9 e cs = .matchesText ↔ applies check_96b796410faf_9 e cs :=
  matches_iff check_96b796410faf_9 e cs
example : tests check_96b796410faf_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第四十一条（节选）　鼓励开展农村牧区公路养护专业技能培训，通过设置公益性岗位、个人或者家庭分段承包等多种方式吸纳当地农牧民从事农村牧区公路养护。
政策表述与事项
-/
def check_96b796410faf_41 : Rule := ⟨"", [.encourage], .none, "开展农村牧区公路养护专业技能培训，通过设置公益性岗位、个人或者家庭分段承包等多种方式吸纳当地农牧民从事农村牧区公路养护"⟩
theorem rule_96b796410faf_41 (e : Evidence) (cs : List Claim) :
    review check_96b796410faf_41 e cs = .matchesText ↔ applies check_96b796410faf_41 e cs :=
  matches_iff check_96b796410faf_41 e cs
example : tests check_96b796410faf_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第四十九条（节选）　鼓励依托城乡客运网络，推行货运班线、客运班车代运邮件等农村牧区物流组织模式。
政策表述与事项
-/
def check_96b796410faf_49 : Rule := ⟨"", [.encourage], .none, "依托城乡客运网络，推行货运班线、客运班车代运邮件等农村牧区物流组织模式"⟩
theorem rule_96b796410faf_49 (e : Evidence) (cs : List Claim) :
    review check_96b796410faf_49 e cs = .matchesText ↔ applies check_96b796410faf_49 e cs :=
  matches_iff check_96b796410faf_49 e cs
example : tests check_96b796410faf_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第四条（节选）　各级人民政府支持、引导农牧民和农牧业生产经营组织自主选用先进适用的农牧业机械，加快农牧业机械装备更新，促进农牧业机械技术不断进步。
政策表述与事项
-/
def check_f030eb92fbd2_4 : Rule := ⟨"各级人民政府", [.support, .guide], .none, "农牧民和农牧业生产经营组织自主选用先进适用的农牧业机械，加快农牧业机械装备更新，促进农牧业机械技术不断进步"⟩
theorem rule_f030eb92fbd2_4 (e : Evidence) (cs : List Claim) :
    review check_f030eb92fbd2_4 e cs = .matchesText ↔ applies check_f030eb92fbd2_4 e cs :=
  matches_iff check_f030eb92fbd2_4 e cs
example : tests check_f030eb92fbd2_4 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第七条（节选）　鼓励合理应用地膜覆盖减量技术，推动地膜科学使用。
政策表述与事项
-/
def check_9d63519564a1_7 : Rule := ⟨"", [.encourage], .none, "合理应用地膜覆盖减量技术，推动地膜科学使用"⟩
theorem rule_9d63519564a1_7 (e : Evidence) (cs : List Claim) :
    review check_9d63519564a1_7 e cs = .matchesText ↔ applies check_9d63519564a1_7 e cs :=
  matches_iff check_9d63519564a1_7 e cs
example : tests check_9d63519564a1_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第十三条（节选）　鼓励农村土地承包方与受让方在签订土地经营权流转合同时，对农用薄膜的回收作出约定。
政策表述与事项
-/
def check_9d63519564a1_13 : Rule := ⟨"", [.encourage], .none, "农村土地承包方与受让方在签订土地经营权流转合同时，对农用薄膜的回收作出约定"⟩
theorem rule_9d63519564a1_13 (e : Evidence) (cs : List Claim) :
    review check_9d63519564a1_13 e cs = .matchesText ↔ applies check_9d63519564a1_13 e cs :=
  matches_iff check_9d63519564a1_13 e cs
example : tests check_9d63519564a1_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第十四条（节选）　鼓励农用薄膜生产者、销售者以及回收再利用企业、回收网点或者其他组织开展合作，采取以销定收、包片回收等多种方式，推动农用薄膜回收离田。
政策表述与事项
-/
def check_9d63519564a1_14 : Rule := ⟨"", [.encourage], .none, "农用薄膜生产者、销售者以及回收再利用企业、回收网点或者其他组织开展合作，采取以销定收、包片回收等多种方式，推动农用薄膜回收离田"⟩
theorem rule_9d63519564a1_14 (e : Evidence) (cs : List Claim) :
    review check_9d63519564a1_14 e cs = .matchesText ↔ applies check_9d63519564a1_14 e cs :=
  matches_iff check_9d63519564a1_14 e cs
example : tests check_9d63519564a1_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第十条（节选）　倡导公民树立正确的出生缺陷防治观念，增强优生意识，学习掌握出生缺陷防治知识，主动接受出生缺陷防治服务。
政策表述与事项
-/
def check_196bc935b676_10 : Rule := ⟨"", [.advocate], .none, "公民树立正确的出生缺陷防治观念，增强优生意识，学习掌握出生缺陷防治知识，主动接受出生缺陷防治服务"⟩
theorem rule_196bc935b676_10 (e : Evidence) (cs : List Claim) :
    review check_196bc935b676_10 e cs = .matchesText ↔ applies check_196bc935b676_10 e cs :=
  matches_iff check_196bc935b676_10 e cs
example : tests check_196bc935b676_10 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第二十九条（节选）　鼓励和支持高等院校、科研院所、医疗机构等单位开展出生缺陷防治科学技术研究，促进出生缺陷防治科研成果和技术的转化应用，提高出生缺陷防治水平。
政策表述与事项
-/
def check_196bc935b676_29 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研院所、医疗机构等单位开展出生缺陷防治科学技术研究，促进出生缺陷防治科研成果和技术的转化应用，提高出生缺陷防治水平"⟩
theorem rule_196bc935b676_29 (e : Evidence) (cs : List Claim) :
    review check_196bc935b676_29 e cs = .matchesText ↔ applies check_196bc935b676_29 e cs :=
  matches_iff check_196bc935b676_29 e cs
example : tests check_196bc935b676_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第九条（节选）　鼓励、支持固体废物污染防治的科学研究、技术开发、先进技术推广和科学普及，加强固体废物污染防治科技支撑。
政策表述与事项
-/
def check_36263f3e8730_9 : Rule := ⟨"", [.encourage, .support], .none, "固体废物污染防治的科学研究、技术开发、先进技术推广和科学普及，加强固体废物污染防治科技支撑"⟩
theorem rule_36263f3e8730_9 (e : Evidence) (cs : List Claim) :
    review check_36263f3e8730_9 e cs = .matchesText ↔ applies check_36263f3e8730_9 e cs :=
  matches_iff check_36263f3e8730_9 e cs
example : tests check_36263f3e8730_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第四十六条（节选）　鼓励和支持科研单位、固体废物产生单位、固体废物利用单位、固体废物处置单位等联合研究开发固体废物综合利用、集中处置等新技术，建立科研成果转化机制。
政策表述与事项
-/
def check_36263f3e8730_46 : Rule := ⟨"", [.encourage, .support], .none, "科研单位、固体废物产生单位、固体废物利用单位、固体废物处置单位等联合研究开发固体废物综合利用、集中处置等新技术，建立科研成果转化机制"⟩
theorem rule_36263f3e8730_46 (e : Evidence) (cs : List Claim) :
    review check_36263f3e8730_46 e cs = .matchesText ↔ applies check_36263f3e8730_46 e cs :=
  matches_iff check_36263f3e8730_46 e cs
example : tests check_36263f3e8730_46 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第十四条（节选）　鼓励苏木乡镇人民政府因地制宜确定农村牧区生活垃圾投放、收集、运输和处理管理模式，合理开展生活垃圾分类投放、收集、运输、处理和资源化利用。
政策表述与事项
-/
def check_e14b1fca1121_14 : Rule := ⟨"", [.encourage], .none, "苏木乡镇人民政府因地制宜确定农村牧区生活垃圾投放、收集、运输和处理管理模式，合理开展生活垃圾分类投放、收集、运输、处理和资源化利用"⟩
theorem rule_e14b1fca1121_14 (e : Evidence) (cs : List Claim) :
    review check_e14b1fca1121_14 e cs = .matchesText ↔ applies check_e14b1fca1121_14 e cs :=
  matches_iff check_e14b1fca1121_14 e cs
example : tests check_e14b1fca1121_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第二十八条（节选）　鼓励利用山体、水系、城镇绿地等资源，因地制宜建设连接公园、街头绿地、风景林地、历史古迹的绿色廊道。
政策表述与事项
-/
def check_06852a159302_28 : Rule := ⟨"", [.encourage], .none, "利用山体、水系、城镇绿地等资源，因地制宜建设连接公园、街头绿地、风景林地、历史古迹的绿色廊道"⟩
theorem rule_06852a159302_28 (e : Evidence) (cs : List Claim) :
    review check_06852a159302_28 e cs = .matchesText ↔ applies check_06852a159302_28 e cs :=
  matches_iff check_06852a159302_28 e cs
example : tests check_06852a159302_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第十五条（节选）　鼓励、支持钢铁、水泥、焦化等重点行业和燃煤锅炉采用超低排放等技术，减少大气污染物的排放。
政策表述与事项
-/
def check_d4b55fb3a4a9_15 : Rule := ⟨"", [.encourage, .support], .none, "钢铁、水泥、焦化等重点行业和燃煤锅炉采用超低排放等技术，减少大气污染物的排放"⟩
theorem rule_d4b55fb3a4a9_15 (e : Evidence) (cs : List Claim) :
    review check_d4b55fb3a4a9_15 e cs = .matchesText ↔ applies check_d4b55fb3a4a9_15 e cs :=
  matches_iff check_d4b55fb3a4a9_15 e cs
example : tests check_d4b55fb3a4a9_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第六十四条（节选）　鼓励和倡导文明、绿色、生态祭祀。
政策表述与事项
-/
def check_d4b55fb3a4a9_64 : Rule := ⟨"", [.encourage, .advocate], .none, "文明、绿色、生态祭祀"⟩
theorem rule_d4b55fb3a4a9_64 (e : Evidence) (cs : List Claim) :
    review check_d4b55fb3a4a9_64 e cs = .matchesText ↔ applies check_d4b55fb3a4a9_64 e cs :=
  matches_iff check_d4b55fb3a4a9_64 e cs
example : tests check_d4b55fb3a4a9_64 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第九条（节选）　自治区鼓励和支持保护区相关科学技术研究开发和应用推广，加强保护区相关专业人才培养，强化科技创新对保护区建设的支撑作用。
政策表述与事项
-/
def check_f312c8f03281_9 : Rule := ⟨"自治区", [.encourage, .support], .none, "保护区相关科学技术研究开发和应用推广，加强保护区相关专业人才培养，强化科技创新对保护区建设的支撑作用"⟩
theorem rule_f312c8f03281_9 (e : Evidence) (cs : List Claim) :
    review check_f312c8f03281_9 e cs = .matchesText ↔ applies check_f312c8f03281_9 e cs :=
  matches_iff check_f312c8f03281_9 e cs
example : tests check_f312c8f03281_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第十五条（节选）　自治区支持黄河、嫩江、西辽河流域和呼伦贝尔、锡林郭勒草原等奶源基地饲草料种植，推进国产优质苜蓿提质增产，对优质饲草料收储和苜蓿草种植给予补贴，扩大饲草料种植面积，就地就近保障饲草料供应。
政策表述与事项
-/
def check_2c16d4a8301a_15 : Rule := ⟨"自治区", [.support], .none, "黄河、嫩江、西辽河流域和呼伦贝尔、锡林郭勒草原等奶源基地饲草料种植，推进国产优质苜蓿提质增产，对优质饲草料收储和苜蓿草种植给予补贴，扩大饲草料种植面积，就地就近保障饲草料供应"⟩
theorem rule_2c16d4a8301a_15 (e : Evidence) (cs : List Claim) :
    review check_2c16d4a8301a_15 e cs = .matchesText ↔ applies check_2c16d4a8301a_15 e cs :=
  matches_iff check_2c16d4a8301a_15 e cs
example : tests check_2c16d4a8301a_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第二十三条（节选）　鼓励大型乳制品生产者与奶畜养殖者建立长期稳定的合作关系，带动奶畜养殖者协同发展。
政策表述与事项
-/
def check_2c16d4a8301a_23 : Rule := ⟨"", [.encourage], .none, "大型乳制品生产者与奶畜养殖者建立长期稳定的合作关系，带动奶畜养殖者协同发展"⟩
theorem rule_2c16d4a8301a_23 (e : Evidence) (cs : List Claim) :
    review check_2c16d4a8301a_23 e cs = .matchesText ↔ applies check_2c16d4a8301a_23 e cs :=
  matches_iff check_2c16d4a8301a_23 e cs
example : tests check_2c16d4a8301a_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第二十九条（节选）　鼓励支持乳制品生产者自建、收购养殖场，提高自有奶源比例；
政策表述与事项
-/
def check_2c16d4a8301a_29 : Rule := ⟨"", [.encourage, .support], .none, "乳制品生产者自建、收购养殖场，提高自有奶源比例"⟩
theorem rule_2c16d4a8301a_29 (e : Evidence) (cs : List Claim) :
    review check_2c16d4a8301a_29 e cs = .matchesText ↔ applies check_2c16d4a8301a_29 e cs :=
  matches_iff check_2c16d4a8301a_29 e cs
example : tests check_2c16d4a8301a_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第三十条（节选）　鼓励和支持乳制品生产者开展精深加工，加强产品创新研发，开发高科技、高品质、高附加值的乳制品，优化乳制品结构，提升产品质量和效益。
政策表述与事项
-/
def check_2c16d4a8301a_30 : Rule := ⟨"", [.encourage, .support], .none, "乳制品生产者开展精深加工，加强产品创新研发，开发高科技、高品质、高附加值的乳制品，优化乳制品结构，提升产品质量和效益"⟩
theorem rule_2c16d4a8301a_30 (e : Evidence) (cs : List Claim) :
    review check_2c16d4a8301a_30 e cs = .matchesText ↔ applies check_2c16d4a8301a_30 e cs :=
  matches_iff check_2c16d4a8301a_30 e cs
example : tests check_2c16d4a8301a_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第三十五条（节选）　自治区引导乳制品生产者加强产品品质和品牌形象创建，培育羊奶、马奶、驼奶等特色乳制品品牌。
政策表述与事项
-/
def check_2c16d4a8301a_35 : Rule := ⟨"自治区", [.guide], .none, "乳制品生产者加强产品品质和品牌形象创建，培育羊奶、马奶、驼奶等特色乳制品品牌"⟩
theorem rule_2c16d4a8301a_35 (e : Evidence) (cs : List Claim) :
    review check_2c16d4a8301a_35 e cs = .matchesText ↔ applies check_2c16d4a8301a_35 e cs :=
  matches_iff check_2c16d4a8301a_35 e cs
example : tests check_2c16d4a8301a_35 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第二十六条（节选）　鼓励各地利用乡村综合性服务场所，为农牧民婚丧嫁娶等提供普惠性社会服务。
政策表述与事项
-/
def check_fdeaff023468_26 : Rule := ⟨"", [.encourage], .none, "各地利用乡村综合性服务场所，为农牧民婚丧嫁娶等提供普惠性社会服务"⟩
theorem rule_fdeaff023468_26 (e : Evidence) (cs : List Claim) :
    review check_fdeaff023468_26 e cs = .matchesText ↔ applies check_fdeaff023468_26 e cs :=
  matches_iff check_fdeaff023468_26 e cs
example : tests check_fdeaff023468_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第十七条（节选）　鼓励有条件的医疗卫生机构设立与科学健身相关的专科门诊，提供科学健身指导、评估诊疗、运动干预等服务。
政策表述与资格
-/
def check_35eaa63dfc74_17 : Rule := ⟨"", [.encourage], .qualification "有条件的", "医疗卫生机构设立与科学健身相关的专科门诊，提供科学健身指导、评估诊疗、运动干预等服务"⟩
theorem rule_35eaa63dfc74_17 (e : Evidence) (cs : List Claim) :
    review check_35eaa63dfc74_17 e cs = .matchesText ↔ applies check_35eaa63dfc74_17 e cs :=
  matches_iff check_35eaa63dfc74_17 e cs
example : tests check_35eaa63dfc74_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第四十九条（节选）　自治区鼓励高等院校等社会力量开展职业体育教育和职业技能培训，或者与国内外机构等联合培养体育教练员、体育裁判员、体育教师等各类体育专业人才。
政策表述与事项
-/
def check_35eaa63dfc74_49 : Rule := ⟨"自治区", [.encourage], .none, "高等院校等社会力量开展职业体育教育和职业技能培训，或者与国内外机构等联合培养体育教练员、体育裁判员、体育教师等各类体育专业人才"⟩
theorem rule_35eaa63dfc74_49 (e : Evidence) (cs : List Claim) :
    review check_35eaa63dfc74_49 e cs = .matchesText ↔ applies check_35eaa63dfc74_49 e cs :=
  matches_iff check_35eaa63dfc74_49 e cs
example : tests check_35eaa63dfc74_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第二十九条（节选）　鼓励代表根据自身专业特长和实际情况，积极参加社区报到、先行调解等活动，发挥在基层社会治理中的重要作用。
政策表述与事项
-/
def check_527de15b9cc5_29 : Rule := ⟨"", [.encourage], .none, "代表根据自身专业特长和实际情况，积极参加社区报到、先行调解等活动，发挥在基层社会治理中的重要作用"⟩
theorem rule_527de15b9cc5_29 (e : Evidence) (cs : List Claim) :
    review check_527de15b9cc5_29 e cs = .matchesText ↔ applies check_527de15b9cc5_29 e cs :=
  matches_iff check_527de15b9cc5_29 e cs
example : tests check_527de15b9cc5_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第四十四条（节选）　鼓励按照国土空间规划要求，统筹合理利用地表、地上和地下空间，促进城镇土地复合利用、立体利用、综合利用。
政策表述与事项
-/
def check_6e04ed47fe64_44 : Rule := ⟨"", [.encourage], .none, "按照国土空间规划要求，统筹合理利用地表、地上和地下空间，促进城镇土地复合利用、立体利用、综合利用"⟩
theorem rule_6e04ed47fe64_44 (e : Evidence) (cs : List Claim) :
    review check_6e04ed47fe64_44 e cs = .matchesText ↔ applies check_6e04ed47fe64_44 e cs :=
  matches_iff check_6e04ed47fe64_44 e cs
example : tests check_6e04ed47fe64_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第八条（节选）　鼓励妇女自尊、自信、自立、自强，运用法律维护自身合法权益。
政策表述与事项
-/
def check_f4b089e6a679_8 : Rule := ⟨"", [.encourage], .none, "妇女自尊、自信、自立、自强，运用法律维护自身合法权益"⟩
theorem rule_f4b089e6a679_8 (e : Evidence) (cs : List Claim) :
    review check_f4b089e6a679_8 e cs = .matchesText ↔ applies check_f4b089e6a679_8 e cs :=
  matches_iff check_f4b089e6a679_8 e cs
example : tests check_f4b089e6a679_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第四十二条（节选）　鼓励用人单位为在职女职工发放卫生费或者相应价值的卫生用品，并根据社会经济发展水平动态提高标准。
政策表述与事项
-/
def check_f4b089e6a679_42 : Rule := ⟨"", [.encourage], .none, "用人单位为在职女职工发放卫生费或者相应价值的卫生用品，并根据社会经济发展水平动态提高标准"⟩
theorem rule_f4b089e6a679_42 (e : Evidence) (cs : List Claim) :
    review check_f4b089e6a679_42 e cs = .matchesText ↔ applies check_f4b089e6a679_42 e cs :=
  matches_iff check_f4b089e6a679_42 e cs
example : tests check_f4b089e6a679_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第二十一条（节选）　鼓励公园、展览馆、文物古迹、自然风景区等场所，对教师给予减免优惠。
政策表述与事项
-/
def check_ffca3d5b83f3_21 : Rule := ⟨"", [.encourage], .none, "公园、展览馆、文物古迹、自然风景区等场所，对教师给予减免优惠"⟩
theorem rule_ffca3d5b83f3_21 (e : Evidence) (cs : List Claim) :
    review check_ffca3d5b83f3_21 e cs = .matchesText ↔ applies check_ffca3d5b83f3_21 e cs :=
  matches_iff check_ffca3d5b83f3_21 e cs
example : tests check_ffca3d5b83f3_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第八条（节选）　支持高等院校、科研院所与林业生产经营单位开展产学研合作，促进林业科技成果转化。
政策表述与事项
-/
def check_b5fc6387a56f_8 : Rule := ⟨"", [.support], .none, "高等院校、科研院所与林业生产经营单位开展产学研合作，促进林业科技成果转化"⟩
theorem rule_b5fc6387a56f_8 (e : Evidence) (cs : List Claim) :
    review check_b5fc6387a56f_8 e cs = .matchesText ↔ applies check_b5fc6387a56f_8 e cs :=
  matches_iff check_b5fc6387a56f_8 e cs
example : tests check_b5fc6387a56f_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第三十七条（节选）　鼓励国有林场发挥资源、人才、技术等优势，合理发展林下经济，创新国有林场经营模式。
政策表述与事项
-/
def check_b5fc6387a56f_37 : Rule := ⟨"", [.encourage], .none, "国有林场发挥资源、人才、技术等优势，合理发展林下经济，创新国有林场经营模式"⟩
theorem rule_b5fc6387a56f_37 (e : Evidence) (cs : List Claim) :
    review check_b5fc6387a56f_37 e cs = .matchesText ↔ applies check_b5fc6387a56f_37 e cs :=
  matches_iff check_b5fc6387a56f_37 e cs
example : tests check_b5fc6387a56f_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第四十五条（节选）　鼓励和支持保险机构在依法合规前提下，开展经济林保险、林下经济保险、古树名木保险、林业碳汇保险、野生动物致害公众责任保险等业务。
政策表述与事项
-/
def check_b5fc6387a56f_45 : Rule := ⟨"", [.encourage, .support], .none, "保险机构在依法合规前提下，开展经济林保险、林下经济保险、古树名木保险、林业碳汇保险、野生动物致害公众责任保险等业务"⟩
theorem rule_b5fc6387a56f_45 (e : Evidence) (cs : List Claim) :
    review check_b5fc6387a56f_45 e cs = .matchesText ↔ applies check_b5fc6387a56f_45 e cs :=
  matches_iff check_b5fc6387a56f_45 e cs
example : tests check_b5fc6387a56f_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第七条（节选）　自治区鼓励、支持母婴保健领域的教育和科学研究，推广实用、先进的母婴保健技术，普及母婴保健科学知识。
政策表述与事项
-/
def check_1465f11e94df_7 : Rule := ⟨"自治区", [.encourage, .support], .none, "母婴保健领域的教育和科学研究，推广实用、先进的母婴保健技术，普及母婴保健科学知识"⟩
theorem rule_1465f11e94df_7 (e : Evidence) (cs : List Claim) :
    review check_1465f11e94df_7 e cs = .matchesText ↔ applies check_1465f11e94df_7 e cs :=
  matches_iff check_1465f11e94df_7 e cs
example : tests check_1465f11e94df_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第十五条（节选）　鼓励获得取水权的单位和个人，通过调整产业、产品结构和改革工艺等节水措施节约水资源，并依法逐步进行水的使用权有偿转让。
政策表述与事项
-/
def check_f3810f119ebd_15 : Rule := ⟨"", [.encourage], .none, "获得取水权的单位和个人，通过调整产业、产品结构和改革工艺等节水措施节约水资源，并依法逐步进行水的使用权有偿转让"⟩
theorem rule_f3810f119ebd_15 (e : Evidence) (cs : List Claim) :
    review check_f3810f119ebd_15 e cs = .matchesText ↔ applies check_f3810f119ebd_15 e cs :=
  matches_iff check_f3810f119ebd_15 e cs
example : tests check_f3810f119ebd_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第三十七条（节选）　鼓励支持国家机关、企事业单位、社会团体、相关社会组织建立完善家庭学校社会协同育人机制，充分发挥家庭教育实验区、创新实践基地作用，面向社会和本单位职工家庭开展家庭教育指导服务。
政策表述与事项
-/
def check_96cd3e3aa08c_37 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企事业单位、社会团体、相关社会组织建立完善家庭学校社会协同育人机制，充分发挥家庭教育实验区、创新实践基地作用，面向社会和本单位职工家庭开展家庭教育指导服务"⟩
theorem rule_96cd3e3aa08c_37 (e : Evidence) (cs : List Claim) :
    review check_96cd3e3aa08c_37 e cs = .matchesText ↔ applies check_96cd3e3aa08c_37 e cs :=
  matches_iff check_96cd3e3aa08c_37 e cs
example : tests check_96cd3e3aa08c_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第四十五条（节选）　鼓励城乡社区探索建立家庭、学校、社会沟通平台，链接学校、社会的教育资源，为家长提供优质指导服务。
政策表述与事项
-/
def check_96cd3e3aa08c_45 : Rule := ⟨"", [.encourage], .none, "城乡社区探索建立家庭、学校、社会沟通平台，链接学校、社会的教育资源，为家长提供优质指导服务"⟩
theorem rule_96cd3e3aa08c_45 (e : Evidence) (cs : List Claim) :
    review check_96cd3e3aa08c_45 e cs = .matchesText ↔ applies check_96cd3e3aa08c_45 e cs :=
  matches_iff check_96cd3e3aa08c_45 e cs
example : tests check_96cd3e3aa08c_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第四十七条（节选）　鼓励有条件的中小学校、幼儿园、城乡社区、用人单位等积极承担学生假期托管服务和因父母参与应对突发事件而无人照顾的未成年人的托管服务工作，并配合未成年人的父母或者其他监护人做好家庭教育有关工作。
政策表述与资格
-/
def check_96cd3e3aa08c_47 : Rule := ⟨"", [.encourage], .qualification "有条件的", "中小学校、幼儿园、城乡社区、用人单位等积极承担学生假期托管服务和因父母参与应对突发事件而无人照顾的未成年人的托管服务工作，并配合未成年人的父母或者其他监护人做好家庭教育有关工作"⟩
theorem rule_96cd3e3aa08c_47 (e : Evidence) (cs : List Claim) :
    review check_96cd3e3aa08c_47 e cs = .matchesText ↔ applies check_96cd3e3aa08c_47 e cs :=
  matches_iff check_96cd3e3aa08c_47 e cs
example : tests check_96cd3e3aa08c_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第三十五条（节选）　各级人民政府鼓励和支持失业人员和农牧业富余劳动力参加就业技能培训，强化实际操作技能训练，提高培训后的就业率。
政策表述与事项
-/
def check_2f69495977ac_35 : Rule := ⟨"各级人民政府", [.encourage, .support], .none, "失业人员和农牧业富余劳动力参加就业技能培训，强化实际操作技能训练，提高培训后的就业率"⟩
theorem rule_2f69495977ac_35 (e : Evidence) (cs : List Claim) :
    review check_2f69495977ac_35 e cs = .matchesText ↔ applies check_2f69495977ac_35 e cs :=
  matches_iff check_2f69495977ac_35 e cs
example : tests check_2f69495977ac_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第六十二条（节选）　鼓励商贸流通业态与模式创新，推进数字化智能化改造和跨界融合，推动传统消费与新型消费、线上消费与线下消费融合发展。
政策表述与事项
-/
def check_2f8fc2b24433_62 : Rule := ⟨"", [.encourage], .none, "商贸流通业态与模式创新，推进数字化智能化改造和跨界融合，推动传统消费与新型消费、线上消费与线下消费融合发展"⟩
theorem rule_2f8fc2b24433_62 (e : Evidence) (cs : List Claim) :
    review check_2f8fc2b24433_62 e cs = .matchesText ↔ applies check_2f8fc2b24433_62 e cs :=
  matches_iff check_2f8fc2b24433_62 e cs
example : tests check_2f8fc2b24433_62 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第六十三条（节选）　鼓励企业在新兴领域积极融入国际产业分工合作，更好地利用国际资源和市场，开展跨领域跨行业协同创新，提高自主创新能力，加强国际交流合作。
政策表述与事项
-/
def check_2f8fc2b24433_63 : Rule := ⟨"", [.encourage], .none, "企业在新兴领域积极融入国际产业分工合作，更好地利用国际资源和市场，开展跨领域跨行业协同创新，提高自主创新能力，加强国际交流合作"⟩
theorem rule_2f8fc2b24433_63 (e : Evidence) (cs : List Claim) :
    review check_2f8fc2b24433_63 e cs = .matchesText ↔ applies check_2f8fc2b24433_63 e cs :=
  matches_iff check_2f8fc2b24433_63 e cs
example : tests check_2f8fc2b24433_63 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第六十六条（节选）　支持具备条件的地区围绕产业链核心环节和前沿领域，深化国际科技交流合作，加强基础研究和原始创新，推动重点产业链创新升级。
政策表述与资格
-/
def check_2f8fc2b24433_66 : Rule := ⟨"", [.support], .qualification "具备条件的", "地区围绕产业链核心环节和前沿领域，深化国际科技交流合作，加强基础研究和原始创新，推动重点产业链创新升级"⟩
theorem rule_2f8fc2b24433_66 (e : Evidence) (cs : List Claim) :
    review check_2f8fc2b24433_66 e cs = .matchesText ↔ applies check_2f8fc2b24433_66 e cs :=
  matches_iff check_2f8fc2b24433_66 e cs
example : tests check_2f8fc2b24433_66 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第六十七条（节选）　鼓励有条件的高等院校、科研机构与有关国家高等院校、科研机构合作办学，通过共建科研平台、联合培养学生、人员互访、合作研究等形式开展合作交流。
政策表述与资格
-/
def check_2f8fc2b24433_67 : Rule := ⟨"", [.encourage], .qualification "有条件的", "高等院校、科研机构与有关国家高等院校、科研机构合作办学，通过共建科研平台、联合培养学生、人员互访、合作研究等形式开展合作交流"⟩
theorem rule_2f8fc2b24433_67 (e : Evidence) (cs : List Claim) :
    review check_2f8fc2b24433_67 e cs = .matchesText ↔ applies check_2f8fc2b24433_67 e cs :=
  matches_iff check_2f8fc2b24433_67 e cs
example : tests check_2f8fc2b24433_67 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第六十九条（节选）　鼓励和引导文化企业参与文化产品和服务出口、在境外开展文化领域投资合作，完善文化产品和服务进出口交易平台体系，提高文化传播能力。
政策表述与事项
-/
def check_2f8fc2b24433_69 : Rule := ⟨"", [.encourage, .guide], .none, "文化企业参与文化产品和服务出口、在境外开展文化领域投资合作，完善文化产品和服务进出口交易平台体系，提高文化传播能力"⟩
theorem rule_2f8fc2b24433_69 (e : Evidence) (cs : List Claim) :
    review check_2f8fc2b24433_69 e cs = .matchesText ↔ applies check_2f8fc2b24433_69 e cs :=
  matches_iff check_2f8fc2b24433_69 e cs
example : tests check_2f8fc2b24433_69 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第二十条（节选）　鼓励发展高铝粉煤灰提取氧化铝、铝硅合金等粉煤灰综合利用产业，建设国家粉煤灰资源综合利用基地。
政策表述与事项
-/
def check_ef5c8663406c_20 : Rule := ⟨"", [.encourage], .none, "发展高铝粉煤灰提取氧化铝、铝硅合金等粉煤灰综合利用产业，建设国家粉煤灰资源综合利用基地"⟩
theorem rule_ef5c8663406c_20 (e : Evidence) (cs : List Claim) :
    review check_ef5c8663406c_20 e cs = .matchesText ↔ applies check_ef5c8663406c_20 e cs :=
  matches_iff check_ef5c8663406c_20 e cs
example : tests check_ef5c8663406c_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第三十三条（节选）　鼓励通过光伏生态、农光互补、林光互补等方式，在光伏场区配套发展种植业、林业、生态观光农业、沙漠经济，助力乡村振兴。
政策表述与方式
-/
def check_ef5c8663406c_33 : Rule := ⟨"", [.encourage], .method "通过光伏生态、农光互补、林光互补等方式", "在光伏场区配套发展种植业、林业、生态观光农业、沙漠经济，助力乡村振兴"⟩
theorem rule_ef5c8663406c_33 (e : Evidence) (cs : List Claim) :
    review check_ef5c8663406c_33 e cs = .matchesText ↔ applies check_ef5c8663406c_33 e cs :=
  matches_iff check_ef5c8663406c_33 e cs
example : tests check_ef5c8663406c_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第三十四条（节选）　鼓励工业园区建设低碳工业园示范项目，通过自建分布式能源、绿色电力交易、绿证交易等方式，实现园区新增用电需求主要由新能源满足，提升园区整体能效。
政策表述与事项
-/
def check_ef5c8663406c_34 : Rule := ⟨"", [.encourage], .none, "工业园区建设低碳工业园示范项目，通过自建分布式能源、绿色电力交易、绿证交易等方式，实现园区新增用电需求主要由新能源满足，提升园区整体能效"⟩
theorem rule_ef5c8663406c_34 (e : Evidence) (cs : List Claim) :
    review check_ef5c8663406c_34 e cs = .matchesText ↔ applies check_ef5c8663406c_34 e cs :=
  matches_iff check_ef5c8663406c_34 e cs
example : tests check_ef5c8663406c_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第五十条（节选）　鼓励矿山企业采用保水开采技术，降低对区域原始水源等生态环境的破坏。
政策表述与事项
-/
def check_32c322bcd58d_50 : Rule := ⟨"", [.encourage], .none, "矿山企业采用保水开采技术，降低对区域原始水源等生态环境的破坏"⟩
theorem rule_32c322bcd58d_50 (e : Evidence) (cs : List Claim) :
    review check_32c322bcd58d_50 e cs = .matchesText ↔ applies check_32c322bcd58d_50 e cs :=
  matches_iff check_32c322bcd58d_50 e cs
example : tests check_32c322bcd58d_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第五十六条（节选）　鼓励各地发展生态旅游项目，建设生态休闲旅游目的地，创建生态旅游示范区，培育优质生态旅游品牌，促进生态旅游产业的发展。
政策表述与事项
-/
def check_32c322bcd58d_56 : Rule := ⟨"", [.encourage], .none, "各地发展生态旅游项目，建设生态休闲旅游目的地，创建生态旅游示范区，培育优质生态旅游品牌，促进生态旅游产业的发展"⟩
theorem rule_32c322bcd58d_56 (e : Evidence) (cs : List Claim) :
    review check_32c322bcd58d_56 e cs = .matchesText ↔ applies check_32c322bcd58d_56 e cs :=
  matches_iff check_32c322bcd58d_56 e cs
example : tests check_32c322bcd58d_56 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第二十一条（节选）　鼓励和支持具备条件的国家机关、企业事业单位、人民团体、基层群众性自治组织和其他组织成立的志愿服务队伍，登记成为志愿服务组织。
政策表述与资格
-/
def check_14c79919037a_21 : Rule := ⟨"", [.encourage, .support], .qualification "具备条件的", "国家机关、企业事业单位、人民团体、基层群众性自治组织和其他组织成立的志愿服务队伍，登记成为志愿服务组织"⟩
theorem rule_14c79919037a_21 (e : Evidence) (cs : List Claim) :
    review check_14c79919037a_21 e cs = .matchesText ↔ applies check_14c79919037a_21 e cs :=
  matches_iff check_14c79919037a_21 e cs
example : tests check_14c79919037a_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第二十五条（节选）　鼓励和支持志愿者加入志愿服务组织，提高志愿服务活动的组织化、规范化、专业化水平。
政策表述与事项
-/
def check_14c79919037a_25 : Rule := ⟨"", [.encourage, .support], .none, "志愿者加入志愿服务组织，提高志愿服务活动的组织化、规范化、专业化水平"⟩
theorem rule_14c79919037a_25 (e : Evidence) (cs : List Claim) :
    review check_14c79919037a_25 e cs = .matchesText ↔ applies check_14c79919037a_25 e cs :=
  matches_iff check_14c79919037a_25 e cs
example : tests check_14c79919037a_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第四十八条（节选）　鼓励和支持医院、学校、救助管理机构、养老机构、儿童福利机构等公共服务机构以及公共图书馆、科技馆、博物馆、文化馆、展览馆、城乡社区、机场车站、广场公园、景区景点等场所设立志愿服务站点，为公众参与和接受志愿服务提供便利条件。
政策表述与事项
-/
def check_14c79919037a_48 : Rule := ⟨"", [.encourage, .support], .none, "医院、学校、救助管理机构、养老机构、儿童福利机构等公共服务机构以及公共图书馆、科技馆、博物馆、文化馆、展览馆、城乡社区、机场车站、广场公园、景区景点等场所设立志愿服务站点，为公众参与和接受志愿服务提供便利条件"⟩
theorem rule_14c79919037a_48 (e : Evidence) (cs : List Claim) :
    review check_14c79919037a_48 e cs = .matchesText ↔ applies check_14c79919037a_48 e cs :=
  matches_iff check_14c79919037a_48 e cs
example : tests check_14c79919037a_48 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第十条（节选）　鼓励各民族学生互相学习语言文字，推进各民族学生同校共班，促进各民族学生交往交流交融、共学共进。
政策表述与事项
-/
def check_b3f9693070ff_10 : Rule := ⟨"", [.encourage], .none, "各民族学生互相学习语言文字，推进各民族学生同校共班，促进各民族学生交往交流交融、共学共进"⟩
theorem rule_b3f9693070ff_10 (e : Evidence) (cs : List Claim) :
    review check_b3f9693070ff_10 e cs = .matchesText ↔ applies check_b3f9693070ff_10 e cs :=
  matches_iff check_b3f9693070ff_10 e cs
example : tests check_b3f9693070ff_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第二十七条（节选）　鼓励单位和个人创作、传播有益于文明行为促进的文学、艺术和自然科学、社会科学、工程技术等作品，普及文明行为规范，褒扬文明行为，批评、谴责不文明行为。
政策表述与事项
-/
def check_65c2a0754ffb_27 : Rule := ⟨"", [.encourage], .none, "单位和个人创作、传播有益于文明行为促进的文学、艺术和自然科学、社会科学、工程技术等作品，普及文明行为规范，褒扬文明行为，批评、谴责不文明行为"⟩
theorem rule_65c2a0754ffb_27 (e : Evidence) (cs : List Claim) :
    review check_65c2a0754ffb_27 e cs = .matchesText ↔ applies check_65c2a0754ffb_27 e cs :=
  matches_iff check_65c2a0754ffb_27 e cs
example : tests check_65c2a0754ffb_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第四十三条（节选）　鼓励国有博物馆、文物鉴定评估机构等为公民、组织提供公益性文物鉴定、修复、保管、咨询等服务，普及文物保护和收藏鉴定知识。
政策表述与事项
-/
def check_7a8372014cb8_43 : Rule := ⟨"", [.encourage], .none, "国有博物馆、文物鉴定评估机构等为公民、组织提供公益性文物鉴定、修复、保管、咨询等服务，普及文物保护和收藏鉴定知识"⟩
theorem rule_7a8372014cb8_43 (e : Evidence) (cs : List Claim) :
    review check_7a8372014cb8_43 e cs = .matchesText ↔ applies check_7a8372014cb8_43 e cs :=
  matches_iff check_7a8372014cb8_43 e cs
example : tests check_7a8372014cb8_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第四十四条（节选）　鼓励景区经营者通过委托经营、合作经营、参股等形式引入管理公司，实现景区的专业化、规范化运营。
政策表述与事项
-/
def check_0a3696357db0_44 : Rule := ⟨"", [.encourage], .none, "景区经营者通过委托经营、合作经营、参股等形式引入管理公司，实现景区的专业化、规范化运营"⟩
theorem rule_0a3696357db0_44 (e : Evidence) (cs : List Claim) :
    review check_0a3696357db0_44 e cs = .matchesText ↔ applies check_0a3696357db0_44 e cs :=
  matches_iff check_0a3696357db0_44 e cs
example : tests check_0a3696357db0_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第二十五条（节选）　鼓励建立、开发满足残疾人、老年人需求，并符合无障碍网站设计标准和国家信息无障碍标准的即时通讯、远程医疗、学习教育、地图导航、金融支付、网络购物和预约服务等互联网网站、移动互联网应用程序。
政策表述与事项
-/
def check_98fb0441b9e6_25 : Rule := ⟨"", [.encourage], .none, "建立、开发满足残疾人、老年人需求，并符合无障碍网站设计标准和国家信息无障碍标准的即时通讯、远程医疗、学习教育、地图导航、金融支付、网络购物和预约服务等互联网网站、移动互联网应用程序"⟩
theorem rule_98fb0441b9e6_25 (e : Evidence) (cs : List Claim) :
    review check_98fb0441b9e6_25 e cs = .matchesText ↔ applies check_98fb0441b9e6_25 e cs :=
  matches_iff check_98fb0441b9e6_25 e cs
example : tests check_98fb0441b9e6_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第三十条（节选）　鼓励律师事务所、公证机构、司法鉴定机构、基层法律服务所等法律服务机构，结合所提供的服务内容提供无障碍服务。
政策表述与事项
-/
def check_98fb0441b9e6_30 : Rule := ⟨"", [.encourage], .none, "律师事务所、公证机构、司法鉴定机构、基层法律服务所等法律服务机构，结合所提供的服务内容提供无障碍服务"⟩
theorem rule_98fb0441b9e6_30 (e : Evidence) (cs : List Claim) :
    review check_98fb0441b9e6_30 e cs = .matchesText ↔ applies check_98fb0441b9e6_30 e cs :=
  matches_iff check_98fb0441b9e6_30 e cs
example : tests check_98fb0441b9e6_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第九条（节选）　鼓励企业、社会团体和教育、科研机构等根据本单位实际和行业特点，将参与标准制定情况纳入个人职称评价指标，作为申报专业技术资格和考核工作业绩的成果。
政策表述与事项
-/
def check_b8d13eb8ca14_9 : Rule := ⟨"", [.encourage], .none, "企业、社会团体和教育、科研机构等根据本单位实际和行业特点，将参与标准制定情况纳入个人职称评价指标，作为申报专业技术资格和考核工作业绩的成果"⟩
theorem rule_b8d13eb8ca14_9 (e : Evidence) (cs : List Claim) :
    review check_b8d13eb8ca14_9 e cs = .matchesText ↔ applies check_b8d13eb8ca14_9 e cs :=
  matches_iff check_b8d13eb8ca14_9 e cs
example : tests check_b8d13eb8ca14_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第二十四条（节选）　鼓励企业、社会团体以及教育、科研机构和公民等积极参加国际或者国家标准化活动，参与制定国际标准、国家标准，承担国际标准、国家标准化技术组织秘书处工作或者担任相关职务。
政策表述与事项
-/
def check_b8d13eb8ca14_24 : Rule := ⟨"", [.encourage], .none, "企业、社会团体以及教育、科研机构和公民等积极参加国际或者国家标准化活动，参与制定国际标准、国家标准，承担国际标准、国家标准化技术组织秘书处工作或者担任相关职务"⟩
theorem rule_b8d13eb8ca14_24 (e : Evidence) (cs : List Claim) :
    review check_b8d13eb8ca14_24 e cs = .matchesText ↔ applies check_b8d13eb8ca14_24 e cs :=
  matches_iff check_b8d13eb8ca14_24 e cs
example : tests check_b8d13eb8ca14_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第四十八条（节选）　鼓励、支持档案馆和机关、团体、企业事业单位以及其他组织加强收集和整理具有重要社会价值的档案数字资源，拓宽应用场景，推动档案数字资源在民生服务、政务服务、社会治理等领域的应用。
政策表述与事项
-/
def check_83290b3f8b79_48 : Rule := ⟨"", [.encourage, .support], .none, "档案馆和机关、团体、企业事业单位以及其他组织加强收集和整理具有重要社会价值的档案数字资源，拓宽应用场景，推动档案数字资源在民生服务、政务服务、社会治理等领域的应用"⟩
theorem rule_83290b3f8b79_48 (e : Evidence) (cs : List Claim) :
    review check_83290b3f8b79_48 e cs = .matchesText ↔ applies check_83290b3f8b79_48 e cs :=
  matches_iff check_83290b3f8b79_48 e cs
example : tests check_83290b3f8b79_48 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第十条（节选）　各级人民政府鼓励和支持森林、林木、林地和天然草原、人工草地的经营单位和个人参加森林草原火灾保险，提高防灾减灾能力和灾后自我救助能力。
政策表述与事项
-/
def check_462d6246078b_10 : Rule := ⟨"各级人民政府", [.encourage, .support], .none, "森林、林木、林地和天然草原、人工草地的经营单位和个人参加森林草原火灾保险，提高防灾减灾能力和灾后自我救助能力"⟩
theorem rule_462d6246078b_10 (e : Evidence) (cs : List Claim) :
    review check_462d6246078b_10 e cs = .matchesText ↔ applies check_462d6246078b_10 e cs :=
  matches_iff check_462d6246078b_10 e cs
example : tests check_462d6246078b_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第十一条（节选）　鼓励开发应用建筑墙体保温与结构一体化技术，逐步提高其在建筑中的应用比例。
政策表述与事项
-/
def check_10b765ff0dd5_11 : Rule := ⟨"", [.encourage], .none, "开发应用建筑墙体保温与结构一体化技术，逐步提高其在建筑中的应用比例"⟩
theorem rule_10b765ff0dd5_11 (e : Evidence) (cs : List Claim) :
    review check_10b765ff0dd5_11 e cs = .matchesText ↔ applies check_10b765ff0dd5_11 e cs :=
  matches_iff check_10b765ff0dd5_11 e cs
example : tests check_10b765ff0dd5_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第十五条（节选）　鼓励和支持民营经济组织依法通过出资入股、收购股权、认购可转债、股权置换等形式，参与国有企业改制重组、合资经营和混合所有制改革。
政策表述与事项
-/
def check_0905180b55ea_15 : Rule := ⟨"", [.encourage, .support], .none, "民营经济组织依法通过出资入股、收购股权、认购可转债、股权置换等形式，参与国有企业改制重组、合资经营和混合所有制改革"⟩
theorem rule_0905180b55ea_15 (e : Evidence) (cs : List Claim) :
    review check_0905180b55ea_15 e cs = .matchesText ↔ applies check_0905180b55ea_15 e cs :=
  matches_iff check_0905180b55ea_15 e cs
example : tests check_0905180b55ea_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第二十四条（节选）　鼓励保险机构在依法合规前提下，开发适应民营经济组织分散风险、补偿损失需求的保险产品，为民营经济组织提供贷款保证保险、信用保险，提高贷款保证保险的信贷额度，提高贷款保证保险和信用保险的覆盖率。
政策表述与事项
-/
def check_0905180b55ea_24 : Rule := ⟨"", [.encourage], .none, "保险机构在依法合规前提下，开发适应民营经济组织分散风险、补偿损失需求的保险产品，为民营经济组织提供贷款保证保险、信用保险，提高贷款保证保险的信贷额度，提高贷款保证保险和信用保险的覆盖率"⟩
theorem rule_0905180b55ea_24 (e : Evidence) (cs : List Claim) :
    review check_0905180b55ea_24 e cs = .matchesText ↔ applies check_0905180b55ea_24 e cs :=
  matches_iff check_0905180b55ea_24 e cs
example : tests check_0905180b55ea_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第二十六条（节选）　自治区支持、引导民营经济组织拓展国际交流合作，在海外依法合规开展投资经营等活动。
政策表述与事项
-/
def check_0905180b55ea_26 : Rule := ⟨"自治区", [.support, .guide], .none, "民营经济组织拓展国际交流合作，在海外依法合规开展投资经营等活动"⟩
theorem rule_0905180b55ea_26 (e : Evidence) (cs : List Claim) :
    review check_0905180b55ea_26 e cs = .matchesText ↔ applies check_0905180b55ea_26 e cs :=
  matches_iff check_0905180b55ea_26 e cs
example : tests check_0905180b55ea_26 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第三十条（节选）　鼓励民营经济组织与高等院校、科研院所等合作建立研发机构、技术中心、科研实验基地等科技创新平台，提高民营经济组织技术研发和成果转化能力。
政策表述与事项
-/
def check_0905180b55ea_30 : Rule := ⟨"", [.encourage], .none, "民营经济组织与高等院校、科研院所等合作建立研发机构、技术中心、科研实验基地等科技创新平台，提高民营经济组织技术研发和成果转化能力"⟩
theorem rule_0905180b55ea_30 (e : Evidence) (cs : List Claim) :
    review check_0905180b55ea_30 e cs = .matchesText ↔ applies check_0905180b55ea_30 e cs :=
  matches_iff check_0905180b55ea_30 e cs
example : tests check_0905180b55ea_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第三十五条（节选）　支持民营经济组织依法参与数字化、智能化共性技术研发和数据要素市场建设，依法合理使用数据，对开放的公共数据资源依法进行开发利用，增强数据要素共享性、普惠性、安全性，充分发挥数据赋能作用。
政策表述与事项
-/
def check_0905180b55ea_35 : Rule := ⟨"", [.support], .none, "民营经济组织依法参与数字化、智能化共性技术研发和数据要素市场建设，依法合理使用数据，对开放的公共数据资源依法进行开发利用，增强数据要素共享性、普惠性、安全性，充分发挥数据赋能作用"⟩
theorem rule_0905180b55ea_35 (e : Evidence) (cs : List Claim) :
    review check_0905180b55ea_35 e cs = .matchesText ↔ applies check_0905180b55ea_35 e cs :=
  matches_iff check_0905180b55ea_35 e cs
example : tests check_0905180b55ea_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第八条（节选）　鼓励单位和个人以投资、资助和技术转让等方式参与地方气象防灾减灾项目建设，其合法权益受法律保护。
政策表述与事项
-/
def check_eb56db333575_8 : Rule := ⟨"", [.encourage], .none, "单位和个人以投资、资助和技术转让等方式参与地方气象防灾减灾项目建设，其合法权益受法律保护"⟩
theorem rule_eb56db333575_8 (e : Evidence) (cs : List Claim) :
    review check_eb56db333575_8 e cs = .matchesText ↔ applies check_eb56db333575_8 e cs :=
  matches_iff check_eb56db333575_8 e cs
example : tests check_eb56db333575_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第七条（节选）　自治区鼓励和支持气象灾害防御科学技术研究，推广先进的气象灾害防御技术。
政策表述与事项
-/
def check_4fe28eddcb00_7 : Rule := ⟨"自治区", [.encourage, .support], .none, "气象灾害防御科学技术研究，推广先进的气象灾害防御技术"⟩
theorem rule_4fe28eddcb00_7 (e : Evidence) (cs : List Claim) :
    review check_4fe28eddcb00_7 e cs = .matchesText ↔ applies check_4fe28eddcb00_7 e cs :=
  matches_iff check_4fe28eddcb00_7 e cs
example : tests check_4fe28eddcb00_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第十五条（节选）　自治区鼓励在煤炭生产、经营、管理中推广应用先进技术和装备，推动智能化技术与煤炭产业融合发展，提升煤矿智能化水平。
政策表述与事项
-/
def check_907ec407a9dd_15 : Rule := ⟨"自治区", [.encourage], .none, "在煤炭生产、经营、管理中推广应用先进技术和装备，推动智能化技术与煤炭产业融合发展，提升煤矿智能化水平"⟩
theorem rule_907ec407a9dd_15 (e : Evidence) (cs : List Claim) :
    review check_907ec407a9dd_15 e cs = .matchesText ↔ applies check_907ec407a9dd_15 e cs :=
  matches_iff check_907ec407a9dd_15 e cs
example : tests check_907ec407a9dd_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第九条（节选）　自治区鼓励、支持燃气科学技术研究，推广应用安全、环保、节能、高效、智能的燃气新技术、新工艺、新产品、新材料。
政策表述与事项
-/
def check_ef5ac17367ca_9 : Rule := ⟨"自治区", [.encourage, .support], .none, "燃气科学技术研究，推广应用安全、环保、节能、高效、智能的燃气新技术、新工艺、新产品、新材料"⟩
theorem rule_ef5ac17367ca_9 (e : Evidence) (cs : List Claim) :
    review check_ef5ac17367ca_9 e cs = .matchesText ↔ applies check_ef5ac17367ca_9 e cs :=
  matches_iff check_ef5ac17367ca_9 e cs
example : tests check_ef5ac17367ca_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第六条（节选）　鼓励从事特种设备活动的单位采用物联网、大数据、云计算以及其他先进技术，提高特种设备安全性能和风险管理水平，促进特种设备节能降耗，增强事故防范和应急救援能力。
政策表述与事项
-/
def check_9e1afc177b30_6 : Rule := ⟨"", [.encourage], .none, "从事特种设备活动的单位采用物联网、大数据、云计算以及其他先进技术，提高特种设备安全性能和风险管理水平，促进特种设备节能降耗，增强事故防范和应急救援能力"⟩
theorem rule_9e1afc177b30_6 (e : Evidence) (cs : List Claim) :
    review check_9e1afc177b30_6 e cs = .matchesText ↔ applies check_9e1afc177b30_6 e cs :=
  matches_iff check_9e1afc177b30_6 e cs
example : tests check_9e1afc177b30_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第十五条（节选）　倡导低碳环保出行，构建绿色交通体系。
政策表述与事项
-/
def check_9dc84a2dd00b_15 : Rule := ⟨"", [.advocate], .none, "低碳环保出行，构建绿色交通体系"⟩
theorem rule_9dc84a2dd00b_15 (e : Evidence) (cs : List Claim) :
    review check_9dc84a2dd00b_15 e cs = .matchesText ↔ applies check_9dc84a2dd00b_15 e cs :=
  matches_iff check_9dc84a2dd00b_15 e cs
example : tests check_9dc84a2dd00b_15 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第四十二条（节选）　鼓励在劳动争议、道路交通、医疗卫生、旅游、物业管理、消费者权益保护、土地承包、生态环境保护、金融、保险、知识产权以及其他新业态等矛盾纠纷多发领域建立行业性、专业性调解组织，加强重点领域、新业态领域矛盾纠纷化解服务。
政策表述与事项
-/
def check_e2f459ca545e_42 : Rule := ⟨"", [.encourage], .none, "在劳动争议、道路交通、医疗卫生、旅游、物业管理、消费者权益保护、土地承包、生态环境保护、金融、保险、知识产权以及其他新业态等矛盾纠纷多发领域建立行业性、专业性调解组织，加强重点领域、新业态领域矛盾纠纷化解服务"⟩
theorem rule_e2f459ca545e_42 (e : Evidence) (cs : List Claim) :
    review check_e2f459ca545e_42 e cs = .matchesText ↔ applies check_e2f459ca545e_42 e cs :=
  matches_iff check_e2f459ca545e_42 e cs
example : tests check_e2f459ca545e_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第四十三条（节选）　鼓励商会、行业协会等依法设立商事调解组织，加强投资、金融、证券期货、保险、房地产、工程承包、技术转让、知识产权、国际贸易等领域民商事纠纷调解。
政策表述与事项
-/
def check_e2f459ca545e_43 : Rule := ⟨"", [.encourage], .none, "商会、行业协会等依法设立商事调解组织，加强投资、金融、证券期货、保险、房地产、工程承包、技术转让、知识产权、国际贸易等领域民商事纠纷调解"⟩
theorem rule_e2f459ca545e_43 (e : Evidence) (cs : List Claim) :
    review check_e2f459ca545e_43 e cs = .matchesText ↔ applies check_e2f459ca545e_43 e cs :=
  matches_iff check_e2f459ca545e_43 e cs
example : tests check_e2f459ca545e_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第四十四条（节选）　鼓励通过在线咨询、在线协商、在线调解等方式，实现矛盾纠纷线上化解。
政策表述与方式
-/
def check_e2f459ca545e_44 : Rule := ⟨"", [.encourage], .method "通过在线咨询、在线协商、在线调解等方式", "实现矛盾纠纷线上化解"⟩
theorem rule_e2f459ca545e_44 (e : Evidence) (cs : List Claim) :
    review check_e2f459ca545e_44 e cs = .matchesText ↔ applies check_e2f459ca545e_44 e cs :=
  matches_iff check_e2f459ca545e_44 e cs
example : tests check_e2f459ca545e_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第四十五条（节选）　鼓励社会资本依法参与矿区生态修复，维护参与矿区生态修复的社会资本的合法权益。
政策表述与事项
-/
def check_4b2c6d067d90_45 : Rule := ⟨"", [.encourage], .none, "社会资本依法参与矿区生态修复，维护参与矿区生态修复的社会资本的合法权益"⟩
theorem rule_4b2c6d067d90_45 (e : Evidence) (cs : List Claim) :
    review check_4b2c6d067d90_45 e cs = .matchesText ↔ applies check_4b2c6d067d90_45 e cs :=
  matches_iff check_4b2c6d067d90_45 e cs
example : tests check_4b2c6d067d90_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文节选
第十五条（节选）　鼓励企业事业单位、人民团体、社会组织拓展一卡通应用领域，开展便民服务、惠民消费。
政策表述与事项
-/
def check_a74ae414596f_15 : Rule := ⟨"", [.encourage], .none, "企业事业单位、人民团体、社会组织拓展一卡通应用领域，开展便民服务、惠民消费"⟩
theorem rule_a74ae414596f_15 (e : Evidence) (cs : List Claim) :
    review check_a74ae414596f_15 e cs = .matchesText ↔ applies check_a74ae414596f_15 e cs :=
  matches_iff check_a74ae414596f_15 e cs
example : tests check_a74ae414596f_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第十五条（节选）　鼓励经营主体完善自我约束、自我管理机制，在市场准入前向社会作出公开承诺，发生违法失信行为后自愿接受约束和惩戒。
政策表述与事项
-/
def check_e5e4a3629762_15 : Rule := ⟨"", [.encourage], .none, "经营主体完善自我约束、自我管理机制，在市场准入前向社会作出公开承诺，发生违法失信行为后自愿接受约束和惩戒"⟩
theorem rule_e5e4a3629762_15 (e : Evidence) (cs : List Claim) :
    review check_e5e4a3629762_15 e cs = .matchesText ↔ applies check_e5e4a3629762_15 e cs :=
  matches_iff check_e5e4a3629762_15 e cs
example : tests check_e5e4a3629762_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第五十二条（节选）　自治区鼓励对禁毒工作的社会捐赠，并依法落实税收优惠政策。
政策表述与事项
-/
def check_ebdd3694c9a4_52 : Rule := ⟨"自治区", [.encourage], .none, "对禁毒工作的社会捐赠，并依法落实税收优惠政策"⟩
theorem rule_ebdd3694c9a4_52 (e : Evidence) (cs : List Claim) :
    review check_ebdd3694c9a4_52 e cs = .matchesText ↔ applies check_ebdd3694c9a4_52 e cs :=
  matches_iff check_ebdd3694c9a4_52 e cs
example : tests check_ebdd3694c9a4_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第八条（节选）　鼓励社会力量依法设立科学技术奖项，激励科技创新。
政策表述与事项
-/
def check_455e1f8db19a_8 : Rule := ⟨"", [.encourage], .none, "社会力量依法设立科学技术奖项，激励科技创新"⟩
theorem rule_455e1f8db19a_8 (e : Evidence) (cs : List Claim) :
    review check_455e1f8db19a_8 e cs = .matchesText ↔ applies check_455e1f8db19a_8 e cs :=
  matches_iff check_455e1f8db19a_8 e cs
example : tests check_455e1f8db19a_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第三十七条（节选）　自治区鼓励企业与科学技术研究开发机构、高等学校、职业院校开展多层次、多形式的产学研用合作，构建长效合作机制。
政策表述与事项
-/
def check_455e1f8db19a_37 : Rule := ⟨"自治区", [.encourage], .none, "企业与科学技术研究开发机构、高等学校、职业院校开展多层次、多形式的产学研用合作，构建长效合作机制"⟩
theorem rule_455e1f8db19a_37 (e : Evidence) (cs : List Claim) :
    review check_455e1f8db19a_37 e cs = .matchesText ↔ applies check_455e1f8db19a_37 e cs :=
  matches_iff check_455e1f8db19a_37 e cs
example : tests check_455e1f8db19a_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第三十九条（节选）　鼓励社会力量依法设立的科学技术研究开发机构和技术服务机构，在合理范围内实行科学技术资源开放共享。
政策表述与事项
-/
def check_455e1f8db19a_39 : Rule := ⟨"", [.encourage], .none, "社会力量依法设立的科学技术研究开发机构和技术服务机构，在合理范围内实行科学技术资源开放共享"⟩
theorem rule_455e1f8db19a_39 (e : Evidence) (cs : List Claim) :
    review check_455e1f8db19a_39 e cs = .matchesText ↔ applies check_455e1f8db19a_39 e cs :=
  matches_iff check_455e1f8db19a_39 e cs
example : tests check_455e1f8db19a_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第六十条（节选）　自治区鼓励保险机构加强研发符合科技型企业特点的科技保险产品和服务，提升科学技术保险理赔服务能力，为科技型企业在技术研发、科技成果转化、创新产品应用、知识产权保护等方面提供保险保障。
政策表述与事项
-/
def check_455e1f8db19a_60 : Rule := ⟨"自治区", [.encourage], .none, "保险机构加强研发符合科技型企业特点的科技保险产品和服务，提升科学技术保险理赔服务能力，为科技型企业在技术研发、科技成果转化、创新产品应用、知识产权保护等方面提供保险保障"⟩
theorem rule_455e1f8db19a_60 (e : Evidence) (cs : List Claim) :
    review check_455e1f8db19a_60 e cs = .matchesText ↔ applies check_455e1f8db19a_60 e cs :=
  matches_iff check_455e1f8db19a_60 e cs
example : tests check_455e1f8db19a_60 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第七十七条（节选）　自治区鼓励筑牢祖国北疆安全稳定屏障领域科技创新，发挥科技在促进筑牢祖国北疆安全稳定屏障工作中的作用。
政策表述与事项
-/
def check_18b607b76238_77 : Rule := ⟨"自治区", [.encourage], .none, "筑牢祖国北疆安全稳定屏障领域科技创新，发挥科技在促进筑牢祖国北疆安全稳定屏障工作中的作用"⟩
theorem rule_18b607b76238_77 (e : Evidence) (cs : List Claim) :
    review check_18b607b76238_77 e cs = .matchesText ↔ applies check_18b607b76238_77 e cs :=
  matches_iff check_18b607b76238_77 e cs
example : tests check_18b607b76238_77 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第七十八条（节选）　鼓励赴边就业创业，按照国家、自治区有关规定给予相关税收、用地保障、金融等优惠，推进兴边富民与守边固边协同发展。
政策表述与事项
-/
def check_18b607b76238_78 : Rule := ⟨"", [.encourage], .none, "赴边就业创业，按照国家、自治区有关规定给予相关税收、用地保障、金融等优惠，推进兴边富民与守边固边协同发展"⟩
theorem rule_18b607b76238_78 (e : Evidence) (cs : List Claim) :
    review check_18b607b76238_78 e cs = .matchesText ↔ applies check_18b607b76238_78 e cs :=
  matches_iff check_18b607b76238_78 e cs
example : tests check_18b607b76238_78 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第十七条（节选）　鼓励和引导社会资本投入，挖掘盐碱地开发利用潜力，加快选育耐盐碱特色品种，推广改良盐碱地有效做法，推动盐碱地综合利用。
政策表述与事项
-/
def check_feef28811da8_17 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本投入，挖掘盐碱地开发利用潜力，加快选育耐盐碱特色品种，推广改良盐碱地有效做法，推动盐碱地综合利用"⟩
theorem rule_feef28811da8_17 (e : Evidence) (cs : List Claim) :
    review check_feef28811da8_17 e cs = .matchesText ↔ applies check_feef28811da8_17 e cs :=
  matches_iff check_feef28811da8_17 e cs
example : tests check_feef28811da8_17 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第五十三条（节选）　引导粮食生产者使用科学储粮设施，提高科学储粮水平，减少散堆储粮等造成的损失。
政策表述与事项
-/
def check_feef28811da8_53 : Rule := ⟨"", [.guide], .none, "粮食生产者使用科学储粮设施，提高科学储粮水平，减少散堆储粮等造成的损失"⟩
theorem rule_feef28811da8_53 (e : Evidence) (cs : List Claim) :
    review check_feef28811da8_53 e cs = .matchesText ↔ applies check_feef28811da8_53 e cs :=
  matches_iff check_feef28811da8_53 e cs
example : tests check_feef28811da8_53 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第二十八条（节选）　鼓励畜禽屠宰企业、肉类产品加工企业与高等院校、科研院所合作，加强技术创新和产品研发，提高产品附加值和溢价能力。
政策表述与事项
-/
def check_8c196b277867_28 : Rule := ⟨"", [.encourage], .none, "畜禽屠宰企业、肉类产品加工企业与高等院校、科研院所合作，加强技术创新和产品研发，提高产品附加值和溢价能力"⟩
theorem rule_8c196b277867_28 (e : Evidence) (cs : List Claim) :
    review check_8c196b277867_28 e cs = .matchesText ↔ applies check_8c196b277867_28 e cs :=
  matches_iff check_8c196b277867_28 e cs
example : tests check_8c196b277867_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第三十七条（节选）　鼓励肉业企业、行业协会根据市场需要自主制定和发布团体标准，承担或积极参与国家标准、地方标准、行业标准的制定和实施工作。
政策表述与事项
-/
def check_8c196b277867_37 : Rule := ⟨"", [.encourage], .none, "肉业企业、行业协会根据市场需要自主制定和发布团体标准，承担或积极参与国家标准、地方标准、行业标准的制定和实施工作"⟩
theorem rule_8c196b277867_37 (e : Evidence) (cs : List Claim) :
    review check_8c196b277867_37 e cs = .matchesText ↔ applies check_8c196b277867_37 e cs :=
  matches_iff check_8c196b277867_37 e cs
example : tests check_8c196b277867_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第二十五条（节选）　鼓励已经建成的工业集聚区开展以节水为重点内容的绿色高质量转型升级和循环化改造，加快节水及水循环利用设施建设。
政策表述与事项
-/
def check_ca4ab8dafed7_25 : Rule := ⟨"", [.encourage], .none, "已经建成的工业集聚区开展以节水为重点内容的绿色高质量转型升级和循环化改造，加快节水及水循环利用设施建设"⟩
theorem rule_ca4ab8dafed7_25 (e : Evidence) (cs : List Claim) :
    review check_ca4ab8dafed7_25 e cs = .matchesText ↔ applies check_ca4ab8dafed7_25 e cs :=
  matches_iff check_ca4ab8dafed7_25 e cs
example : tests check_ca4ab8dafed7_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第二十条（节选）　鼓励和支持单位和个人按照草原保护、建设、利用规划进行人工草地建设、天然草原改良和饲草饲料基地建设，稳定和提高草原生产能力。
政策表述与事项
-/
def check_0a9b6a3c3d84_20 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人按照草原保护、建设、利用规划进行人工草地建设、天然草原改良和饲草饲料基地建设，稳定和提高草原生产能力"⟩
theorem rule_0a9b6a3c3d84_20 (e : Evidence) (cs : List Claim) :
    review check_0a9b6a3c3d84_20 e cs = .matchesText ↔ applies check_0a9b6a3c3d84_20 e cs :=
  matches_iff check_0a9b6a3c3d84_20 e cs
example : tests check_0a9b6a3c3d84_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第三十九条（节选）　鼓励和支持保险机构在依法合规前提下，创新草原保险产品，开展草原生态保护、防范草原灾害、促进灾后恢复等保险业务。
政策表述与事项
-/
def check_0a9b6a3c3d84_39 : Rule := ⟨"", [.encourage, .support], .none, "保险机构在依法合规前提下，创新草原保险产品，开展草原生态保护、防范草原灾害、促进灾后恢复等保险业务"⟩
theorem rule_0a9b6a3c3d84_39 (e : Evidence) (cs : List Claim) :
    review check_0a9b6a3c3d84_39 e cs = .matchesText ↔ applies check_0a9b6a3c3d84_39 e cs :=
  matches_iff check_0a9b6a3c3d84_39 e cs
example : tests check_0a9b6a3c3d84_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第二十九条（节选）　鼓励有条件的地区对草场面积少、收入低的牧民，实施不低于当地最低生活保障标准的补助措施。
政策表述与资格
-/
def check_f8399a4da9b8_29 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区对草场面积少、收入低的牧民，实施不低于当地最低生活保障标准的补助措施"⟩
theorem rule_f8399a4da9b8_29 (e : Evidence) (cs : List Claim) :
    review check_f8399a4da9b8_29 e cs = .matchesText ↔ applies check_f8399a4da9b8_29 e cs :=
  matches_iff check_f8399a4da9b8_29 e cs
example : tests check_f8399a4da9b8_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第四十一条（节选）　鼓励有条件的地方探索建立裸露沙地、退化林地和退化、沙化、盐渍化草原收储机制，开展规模化治理。
政策表述与资格
-/
def check_25760ed43daa_41 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地方探索建立裸露沙地、退化林地和退化、沙化、盐渍化草原收储机制，开展规模化治理"⟩
theorem rule_25760ed43daa_41 (e : Evidence) (cs : List Claim) :
    review check_25760ed43daa_41 e cs = .matchesText ↔ applies check_25760ed43daa_41 e cs :=
  matches_iff check_25760ed43daa_41 e cs
example : tests check_25760ed43daa_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第九条（节选）　自治区鼓励、支持防震减灾的科学技术研究，参与国际、国内合作交流，推广应用先进的科学技术成果。
政策表述与事项
-/
def check_92768b507d8b_9 : Rule := ⟨"自治区", [.encourage, .support], .none, "防震减灾的科学技术研究，参与国际、国内合作交流，推广应用先进的科学技术成果"⟩
theorem rule_92768b507d8b_9 (e : Evidence) (cs : List Claim) :
    review check_92768b507d8b_9 e cs = .matchesText ↔ applies check_92768b507d8b_9 e cs :=
  matches_iff check_92768b507d8b_9 e cs
example : tests check_92768b507d8b_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第四十二条（节选）　鼓励、支持适宜的非物质文化遗产代表性项目，在保持原真性基础上实施生产性保护，推动非物质文化遗产融入现代社会生活。
政策表述与事项
-/
def check_6aff1fe5dfaf_42 : Rule := ⟨"", [.encourage, .support], .none, "适宜的非物质文化遗产代表性项目，在保持原真性基础上实施生产性保护，推动非物质文化遗产融入现代社会生活"⟩
theorem rule_6aff1fe5dfaf_42 (e : Evidence) (cs : List Claim) :
    review check_6aff1fe5dfaf_42 e cs = .matchesText ↔ applies check_6aff1fe5dfaf_42 e cs :=
  matches_iff check_6aff1fe5dfaf_42 e cs
example : tests check_6aff1fe5dfaf_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第四十五条（节选）　鼓励、支持在人群密集的公共场所和公共环境，设置宣传、展示非物质文化遗产代表性项目的宣传牌、宣传栏和电子屏。
政策表述与事项
-/
def check_6aff1fe5dfaf_45 : Rule := ⟨"", [.encourage, .support], .none, "在人群密集的公共场所和公共环境，设置宣传、展示非物质文化遗产代表性项目的宣传牌、宣传栏和电子屏"⟩
theorem rule_6aff1fe5dfaf_45 (e : Evidence) (cs : List Claim) :
    review check_6aff1fe5dfaf_45 e cs = .matchesText ↔ applies check_6aff1fe5dfaf_45 e cs :=
  matches_iff check_6aff1fe5dfaf_45 e cs
example : tests check_6aff1fe5dfaf_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第四十七条（节选）　鼓励、支持公民、法人和其他组织依法成立非物质文化遗产研究机构，设立展示和传承场所，举办公益性非物质文化遗产展示活动，研究、收藏、展示、传承非物质文化遗产代表性项目。
政策表述与事项
-/
def check_6aff1fe5dfaf_47 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织依法成立非物质文化遗产研究机构，设立展示和传承场所，举办公益性非物质文化遗产展示活动，研究、收藏、展示、传承非物质文化遗产代表性项目"⟩
theorem rule_6aff1fe5dfaf_47 (e : Evidence) (cs : List Claim) :
    review check_6aff1fe5dfaf_47 e cs = .matchesText ↔ applies check_6aff1fe5dfaf_47 e cs :=
  matches_iff check_6aff1fe5dfaf_47 e cs
example : tests check_6aff1fe5dfaf_47 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第五十五条（节选）　鼓励、支持公民、法人和其他组织合理利用非物质文化遗产资源，进行文化创新，开发具有地方、民族特色和市场潜力的文化产品和文化服务。
政策表述与事项
-/
def check_6aff1fe5dfaf_55 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织合理利用非物质文化遗产资源，进行文化创新，开发具有地方、民族特色和市场潜力的文化产品和文化服务"⟩
theorem rule_6aff1fe5dfaf_55 (e : Evidence) (cs : List Claim) :
    review check_6aff1fe5dfaf_55 e cs = .matchesText ↔ applies check_6aff1fe5dfaf_55 e cs :=
  matches_iff check_6aff1fe5dfaf_55 e cs
example : tests check_6aff1fe5dfaf_55 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第四十五条（节选）　鼓励组织和个人开展革命文物宣传教育、研讨交流以及创意产品研发，编纂、出版、制作革命文物知识读本、理论书籍、影视作品等，推进革命文物的传承利用。
政策表述与事项
-/
def check_2076cf565ee9_45 : Rule := ⟨"", [.encourage], .none, "组织和个人开展革命文物宣传教育、研讨交流以及创意产品研发，编纂、出版、制作革命文物知识读本、理论书籍、影视作品等，推进革命文物的传承利用"⟩
theorem rule_2076cf565ee9_45 (e : Evidence) (cs : List Claim) :
    review check_2076cf565ee9_45 e cs = .matchesText ↔ applies check_2076cf565ee9_45 e cs :=
  matches_iff check_2076cf565ee9_45 e cs
example : tests check_2076cf565ee9_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第九条（节选）　鼓励和支持食品小作坊、小餐饮店和小食杂店改善生产经营条件、加强创新研发，推进生产加工经营规模化和规范化，逐步向食品生产经营企业提档升级。
政策表述与事项
-/
def check_0c1b0e5c5225_9 : Rule := ⟨"", [.encourage, .support], .none, "食品小作坊、小餐饮店和小食杂店改善生产经营条件、加强创新研发，推进生产加工经营规模化和规范化，逐步向食品生产经营企业提档升级"⟩
theorem rule_0c1b0e5c5225_9 (e : Evidence) (cs : List Claim) :
    review check_0c1b0e5c5225_9 e cs = .matchesText ↔ applies check_0c1b0e5c5225_9 e cs :=
  matches_iff check_0c1b0e5c5225_9 e cs
example : tests check_0c1b0e5c5225_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第十八条（节选）　鼓励采用先进技术利用固体废物进行高速公路建设，促进高速公路建设低碳发展。
政策表述与事项
-/
def check_3e52f676acb8_18 : Rule := ⟨"", [.encourage], .none, "采用先进技术利用固体废物进行高速公路建设，促进高速公路建设低碳发展"⟩
theorem rule_3e52f676acb8_18 (e : Evidence) (cs : List Claim) :
    review check_3e52f676acb8_18 e cs = .matchesText ↔ applies check_3e52f676acb8_18 e cs :=
  matches_iff check_3e52f676acb8_18 e cs
example : tests check_3e52f676acb8_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
