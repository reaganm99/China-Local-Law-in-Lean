import Std

/- 《宁波市市容和环境卫生管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2019-08-20，施行日 2019-08-20
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市市容和环境卫生管理条例»

/- 原文
第二十七条　道路上行驶的机动车辆，应当保持外形完好、整洁。
装载砂石、渣土、水泥等散装货物和液体、垃圾、粪便的车辆应当采取密闭、覆盖等措施，不得泄漏、散落、飞扬或者带泥运行。
-/

/- 第二款。特定货物运输须采取密闭、覆盖等措施，且不得出现泄漏、散落、飞扬或带泥运行 -/
def cleanCargoTransport (protects leaks scatters blows carriesMud : Bool) : Bool :=
  protects && !leaks && !scatters && !blows && !carriesMud

theorem coveredLoadFailure (leaks scatters blows carriesMud : Bool)
    (h : leaks || scatters || blows || carriesMud) :
    cleanCargoTransport true leaks scatters blows carriesMud = false := by
  cases leaks <;> cases scatters <;> cases blows <;> cases carriesMud <;>
    simp_all [cleanCargoTransport]

example : cleanCargoTransport true false false false false = true := rfl
example : cleanCargoTransport true false true false false = false := rfl

/- 原文
第三十一条　户外广告设施设置人应当与户外广告设施载体的所有权人签订户外广告设施载体使用协议，依法取得设施载体使用权。户外广告设施载体使用协议不得违反户外广告设施设置规划的要求和本条例关于禁止设置户外广告设施情形的规定。
利用政府性资金投资建设的公共场地、公共设施等载体设置户外商业广告设施的，其载体使用权应当依法通过招标、拍卖等方式取得，具体办法由市人民政府另行制定。
-/

/- 第二款。政府性资金投资建设的公共载体用于设置户外商业广告设施时，载体使用权须依法经招标、拍卖等方式取得 -/
def advertisingAwardRequirement (publiclyFunded publicCarrier commercialOutdoor lawfulAward : Bool) :
    Bool :=
  !(publiclyFunded && publicCarrier && commercialOutdoor) || lawfulAward

theorem publicCommercialAdvertisingRequiresLawfulAward (lawfulAward : Bool) :
    advertisingAwardRequirement true true true lawfulAward = lawfulAward := by
  rfl

example : advertisingAwardRequirement true true true true = true := rfl
example : advertisingAwardRequirement true true true false = false := rfl

end LocalLaw.«浙江省».«宁波市».«宁波市市容和环境卫生管理条例»
